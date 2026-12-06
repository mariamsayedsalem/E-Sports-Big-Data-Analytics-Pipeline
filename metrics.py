from typing import Dict, Optional
from pyspark.sql import DataFrame
from pyspark.sql import functions as F
from pyspark.sql.window import Window

ACTION_EVENTS = (
    "weapon_fire", "player_jump", "player_hurt", "player_death",
    "weapon_reload", "weapon_zoom",
)
OBJECTIVE_EVENTS = (
    "bomb_beginplant", "bomb_planted", "bomb_begindefuse",
    "bomb_defused", "bomb_exploded",
)
REQUIRED_COLUMNS = (
    "match_id", "map_name", "round", "tick", "seconds_from_start",
    "event_time", "event_type", "player_id", "attacker_id", "team_side",
    "weapon", "is_headshot", "damage_taken", "health", "x", "y",
    "total_cash_earned", "total_cash_spent", "cash_spent_this_round",
    "equipment_value", "bomb_site_index", "round_end_code",
)


def validate_input(df: DataFrame) -> DataFrame:
    """Validate the agreed NiFi schema; fail with a useful list of missing fields."""
    missing = sorted(set(REQUIRED_COLUMNS) - set(df.columns))
    if missing:
        raise ValueError("Input is missing NiFi match-event fields: " + ", ".join(missing))
    return df


def normalize_events(df: DataFrame) -> DataFrame:
    """Cast the fields used by analytics and normalize event names."""
    validate_input(df)
    return (df
        .withColumn("match_id", F.col("match_id").cast("string"))
        .withColumn("map_name", F.col("map_name").cast("string"))
        .withColumn("round", F.col("round").cast("long"))
        .withColumn("tick", F.col("tick").cast("long"))
        .withColumn("seconds_from_start", F.col("seconds_from_start").cast("double"))
        .withColumn("event_type", F.lower(F.trim(F.col("event_type"))))
        .withColumn("player_id", F.col("player_id").cast("string"))
        .withColumn("attacker_id", F.col("attacker_id").cast("string"))
        .withColumn("team_side", F.upper(F.trim(F.col("team_side"))))
        .withColumn("x", F.col("x").cast("double"))
        .withColumn("y", F.col("y").cast("double"))
    )


def _mapping(player_team_map: Optional[DataFrame]):
    if player_team_map is None:
        return None
    required = {"player_id", "team_name"}
    if not required.issubset(set(player_team_map.columns)):
        raise ValueError("player_team_map must contain player_id and team_name")
    return player_team_map.select(
        F.col("player_id").cast("string").alias("_map_player_id"),
        F.col("team_name").cast("string").alias("team_name"),
    ).dropDuplicates(["_map_player_id"])


def _attach_player_team(df: DataFrame, player_team_map: Optional[DataFrame],
                        player_col: str = "player_id") -> DataFrame:
    """Attach stable team identity; team_side is only a T/CT fallback."""
    mapping = _mapping(player_team_map)
    if mapping is None:
        return (df.withColumn("team_name", F.lit(None).cast("string"))
                  .withColumn("team_key", F.coalesce(F.col("team_side"), F.lit("UNKNOWN")))
                  .withColumn("team_identity_source", F.lit("team_side_fallback")))
    joined = df.join(F.broadcast(mapping), F.col(player_col) == F.col("_map_player_id"), "left")
    return (joined.drop("_map_player_id")
        .withColumn("team_key", F.coalesce(F.col("team_name"), F.col("team_side"), F.lit("UNKNOWN")))
        .withColumn("team_identity_source",
                    F.when(F.col("team_name").isNotNull(), F.lit("player_team_map"))
                     .otherwise(F.lit("team_side_fallback"))))


def metric_apm(df: DataFrame) -> DataFrame:
    """1. Event-based APM by player and elapsed match minute.

    This is an event-based approximation, not raw keypresses. Snapshot and
    round_end records are intentionally excluded.
    """
    d = normalize_events(df).filter(
        F.col("player_id").isNotNull() & F.col("seconds_from_start").isNotNull()
        & F.col("event_type").isin(*ACTION_EVENTS)
    )
    return (d.withColumn("minute_index", F.floor(F.col("seconds_from_start") / 60).cast("long"))
        .groupBy("match_id", "map_name", "player_id", "minute_index")
        .agg(F.count(F.lit(1)).alias("action_count"))
        .withColumn("apm", F.col("action_count").cast("double"))
        .withColumn("metric_name", F.lit("apm")))


def metric_economy(df: DataFrame) -> DataFrame:
    """2. Latest observed cash/equipment snapshot per player and round in this input."""
    d = normalize_events(df).filter(F.col("player_id").isNotNull())
    w = Window.partitionBy("match_id", "round", "player_id").orderBy(
        F.col("tick").desc_nulls_last(), F.col("seconds_from_start").desc_nulls_last())
    return (d.withColumn("_rn", F.row_number().over(w)).filter(F.col("_rn") == 1)
        .select("match_id", "round", "player_id", "tick", "event_time",
            F.col("total_cash_earned").cast("double").alias("cash_earned_total"),
            F.col("total_cash_spent").cast("double").alias("cash_spent_total"),
            F.col("cash_spent_this_round").cast("double").alias("cash_spent_this_round"),
            F.col("equipment_value").cast("double").alias("equipment_value"))
        .withColumn("metric_name", F.lit("economy_analysis")))


def metric_objectives(df: DataFrame) -> DataFrame:
    """3. Bomb objective lifecycle events with their original event timestamps."""
    return (normalize_events(df).filter(F.col("event_type").isin(*OBJECTIVE_EVENTS))
        .select("match_id", "map_name", "round", "tick", "seconds_from_start",
                "event_time", "event_type", "player_id", "team_side", "bomb_site_index")
        .withColumn("metric_name", F.lit("objective_control_timestamps")))


def metric_kd(df: DataFrame, player_team_map: Optional[DataFrame] = None) -> DataFrame:
    """4. Kills, deaths and K/D per player; suicide/self-kill is not a credited kill."""
    d = normalize_events(df).filter(F.col("event_type") == "player_death")
    kills = (d.filter(F.col("attacker_id").isNotNull() &
                      (F.col("attacker_id") != F.col("player_id")))
        .groupBy("match_id", F.col("attacker_id").alias("player_id"))
        .agg(F.count(F.lit(1)).alias("kills")))
    deaths = (d.filter(F.col("player_id").isNotNull())
        .groupBy("match_id", "player_id")
        .agg(F.count(F.lit(1)).alias("deaths")))
    result = (kills.join(deaths, ["match_id", "player_id"], "full")
        .fillna(0, subset=["kills", "deaths"]))
    mapping = _mapping(player_team_map)
    if mapping is not None:
        result = (result.join(F.broadcast(mapping), result.player_id == mapping._map_player_id, "left")
            .drop("_map_player_id").withColumnRenamed("team_name", "team_name"))
    return (result.withColumn("kd_ratio",
                F.when(F.col("deaths") > 0, F.col("kills") / F.col("deaths"))
                 .otherwise(F.col("kills").cast("double")))
        .withColumn("metric_name", F.lit("elimination_to_death_ratio")))


def metric_momentum(df: DataFrame, player_team_map: Optional[DataFrame] = None,
                    window_seconds: int = 60) -> DataFrame:
    """5. Team kill-minus-death momentum in fixed elapsed-time windows.

    A stable Fluxo/G2 label requires the player_team_map. Without it, the
    victim's T/CT side and the attacker's opposite side are used and marked as
    side-derived; this is not stable team identity across side switches.
    """
    if window_seconds <= 0:
        raise ValueError("window_seconds must be positive")
    d = normalize_events(df).filter(
        (F.col("event_type") == "player_death") & F.col("seconds_from_start").isNotNull())
    mapping = _mapping(player_team_map)
    victims = d.filter(F.col("player_id").isNotNull())
    if mapping is not None:
        vm = victims.join(F.broadcast(mapping), victims.player_id == mapping._map_player_id, "left")
        victim_team = F.coalesce(F.col("team_name"), F.col("team_side"), F.lit("UNKNOWN"))
        victim_rows = vm.select("match_id", "round", "seconds_from_start",
            victim_team.alias("team_key"), F.lit(-1).alias("score_delta"))
        attackers = d.filter(F.col("attacker_id").isNotNull() &
                             (F.col("attacker_id") != F.col("player_id")))
        am = attackers.join(F.broadcast(mapping), attackers.attacker_id == mapping._map_player_id, "left")
        attacker_team = F.coalesce(F.col("team_name"), F.lit("UNKNOWN"))
        attacker_rows = am.select("match_id", "round", "seconds_from_start",
            attacker_team.alias("team_key"), F.lit(1).alias("score_delta"))
        scored = victim_rows.unionByName(attacker_rows)
    else:
        side = F.when(F.col("team_side") == "T", F.lit("CT"))\
                .when(F.col("team_side") == "CT", F.lit("T"))\
                .otherwise(F.lit("UNKNOWN"))
        victim_rows = victims.select("match_id", "round", "seconds_from_start",
            F.coalesce(F.col("team_side"), F.lit("UNKNOWN")).alias("team_key"),
            F.lit(-1).alias("score_delta"))
        attacker_rows = d.filter(F.col("attacker_id").isNotNull() &
                                 (F.col("attacker_id") != F.col("player_id"))).select(
            "match_id", "round", "seconds_from_start", side.alias("team_key"),
            F.lit(1).alias("score_delta"))
        scored = victim_rows.unionByName(attacker_rows)
    buckets = (scored.withColumn("window_start_seconds",
                    (F.floor(F.col("seconds_from_start") / F.lit(window_seconds)) * window_seconds).cast("long"))
        .groupBy("match_id", "round", "team_key", "window_start_seconds")
        .agg(F.sum("score_delta").alias("momentum_score"),
             F.sum(F.when(F.col("score_delta") > 0, 1).otherwise(0)).alias("kills"),
             F.sum(F.when(F.col("score_delta") < 0, 1).otherwise(0)).alias("deaths")))
    w = Window.partitionBy("match_id", "round", "team_key").orderBy("window_start_seconds")
    return (buckets.withColumn("previous_momentum", F.lag("momentum_score").over(w))
        .withColumn("momentum_change", F.col("momentum_score") - F.coalesce("previous_momentum", F.lit(0)))
        .withColumn("metric_name", F.lit("momentum_swings")))


def metric_zone_efficiency(df: DataFrame, player_team_map: Optional[DataFrame] = None,
                           x_bins: int = 3, y_bins: int = 3,
                           coordinate_bounds=None) -> DataFrame:
    """6. Player/team presence and combat indicators by relative coordinate grid.

    NiFi provides x/y but no verified Dust2 callout polygons. GRID_x_y labels
    are therefore honest relative cells, not named map locations. Snapshot rows
    are preferred; event rows with coordinates are a fallback if no snapshots
    exist in the supplied DataFrame.
    """
    if x_bins < 1 or y_bins < 1:
        raise ValueError("x_bins and y_bins must be at least 1")
    d = normalize_events(df).filter(F.col("x").isNotNull() & F.col("y").isNotNull()
                                    & F.col("player_id").isNotNull())
    d = _attach_player_team(d, player_team_map)
    if coordinate_bounds is None:
        bounds = d.agg(F.min("x").alias("min_x"), F.max("x").alias("max_x"),
                       F.min("y").alias("min_y"), F.max("y").alias("max_y"))
        d = d.crossJoin(F.broadcast(bounds))
    else:
        if len(coordinate_bounds) != 4:
            raise ValueError("coordinate_bounds must be (min_x, max_x, min_y, max_y)")
        min_x, max_x, min_y, max_y = coordinate_bounds
        if max_x <= min_x or max_y <= min_y:
            raise ValueError("coordinate_bounds max values must exceed min values")
        d = (d.withColumn("min_x", F.lit(float(min_x)))
              .withColumn("max_x", F.lit(float(max_x)))
              .withColumn("min_y", F.lit(float(min_y)))
              .withColumn("max_y", F.lit(float(max_y))))
    x_span = F.when(F.col("max_x") > F.col("min_x"), F.col("max_x") - F.col("min_x")).otherwise(F.lit(1.0))
    y_span = F.when(F.col("max_y") > F.col("min_y"), F.col("max_y") - F.col("min_y")).otherwise(F.lit(1.0))
    d = (d.withColumn("zone_x", F.least(F.lit(x_bins - 1), F.floor((F.col("x") - F.col("min_x")) / x_span * x_bins)).cast("int"))
          .withColumn("zone_y", F.least(F.lit(y_bins - 1), F.floor((F.col("y") - F.col("min_y")) / y_span * y_bins)).cast("int"))
          .withColumn("zone_id", F.concat(F.lit("GRID_"), F.col("zone_x"), F.lit("_"), F.col("zone_y"))))
    return (d.groupBy("match_id", "round", "team_key", "team_identity_source", "zone_id", "zone_x", "zone_y")
        .agg(F.countDistinct("player_id").alias("players_observed"),
             F.count(F.lit(1)).alias("telemetry_samples"),
             F.sum(F.when(F.col("event_type") == "player_death", 1).otherwise(0)).alias("death_events"),
             F.avg("damage_taken").alias("avg_damage_taken"),
             F.avg("equipment_value").alias("avg_equipment_value"))
        .withColumn("metric_name", F.lit("team_efficiency_across_map_zones")))


def metric_player_streaks(df: DataFrame, streak_length: int = 2,
                          max_gap_seconds: float = 10.0) -> DataFrame:
    """7. Consecutive credited kills by player within a configurable time gap.

    Scope is the DataFrame passed to this function (normally one micro-batch).
    Cross-microbatch streak continuity needs persisted per-player last-kill
    state; see README and TEAM_HANDOFF.md before interpreting live results.
    """
    if streak_length < 2 or max_gap_seconds < 0:
        raise ValueError("streak_length must be >= 2 and max_gap_seconds >= 0")
    d = normalize_events(df).filter(
        (F.col("event_type") == "player_death") & F.col("attacker_id").isNotNull()
        & (F.col("attacker_id") != F.col("player_id")) & F.col("seconds_from_start").isNotNull())
    kills = d.select("match_id", "round", "tick", "seconds_from_start",
                     F.col("attacker_id").alias("player_id"), "weapon")
    w = Window.partitionBy("match_id", "round", "player_id").orderBy(
        F.col("tick").asc_nulls_last(), F.col("seconds_from_start"))
    ordered = kills.withColumn("previous_kill_seconds", F.lag("seconds_from_start").over(w))
    ordered = ordered.withColumn("new_streak", F.when(
        F.col("previous_kill_seconds").isNull() |
        ((F.col("seconds_from_start") - F.col("previous_kill_seconds")) > F.lit(max_gap_seconds)), 1
    ).otherwise(0))
    running = w.rowsBetween(Window.unboundedPreceding, Window.currentRow)
    ordered = ordered.withColumn("streak_group", F.sum("new_streak").over(running))
    return (ordered.groupBy("match_id", "round", "player_id", "streak_group")
        .agg(F.count(F.lit(1)).alias("consecutive_kills"),
             F.min("seconds_from_start").alias("streak_start_seconds"),
             F.max("seconds_from_start").alias("streak_end_seconds"))
        .filter(F.col("consecutive_kills") >= streak_length)
        .withColumn("metric_name", F.lit("standout_player_streaks")))


def calculate_all_metrics(batch_df: DataFrame, player_team_map: Optional[DataFrame] = None,
                          momentum_window_seconds: int = 60) -> Dict[str, DataFrame]:
    """Calculate the seven metric result DataFrames for the supplied DataFrame."""
    return {
        "apm": metric_apm(batch_df),
        "economy": metric_economy(batch_df),
        "objectives": metric_objectives(batch_df),
        "kd_ratio": metric_kd(batch_df, player_team_map),
        "momentum": metric_momentum(batch_df, player_team_map, momentum_window_seconds),
        "zone_efficiency": metric_zone_efficiency(batch_df, player_team_map),
        "player_streaks": metric_player_streaks(batch_df),
    }
