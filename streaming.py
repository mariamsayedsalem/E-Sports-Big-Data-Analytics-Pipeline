from typing import Callable, Optional
from pyspark.sql import DataFrame
from pyspark.sql import functions as F
from metrics import calculate_all_metrics


def parse_kafka_value(kafka_df: DataFrame, schema) -> DataFrame:
    """Parse Kafka value JSON using the shared schema supplied by the team."""
    return (kafka_df.select(F.from_json(F.col("value").cast("string"), schema).alias("event"))
        .select("event.*")
        .filter(F.col("match_id").isNotNull() & F.col("event_type").isNotNull()))


def process_microbatch(batch_df: DataFrame, batch_id: int,
                       result_handler: Optional[Callable] = None,
                       player_team_map: Optional[DataFrame] = None,
                       momentum_window_seconds: int = 60) -> None:
    """Compute all metrics and pass each result to Person 6's handler.

    Handler signature: result_handler(metric_key, result_df, batch_id).
    If no handler is supplied, results are printed for development/demo only.
    """
    if batch_df.isEmpty():
        return
    result_frames = calculate_all_metrics(batch_df, player_team_map, momentum_window_seconds)
    for metric_key, result_df in result_frames.items():
        if result_handler is not None:
            result_handler(metric_key, result_df, batch_id)
        else:
            print(f"\\n=== Person 5 | {metric_key} | batch {batch_id} ===")
            result_df.show(30, truncate=False)
