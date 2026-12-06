from pyspark.sql import DataFrame
from pyspark.sql import functions as F

MYSQL_URL = "jdbc:mysql://localhost:3306/esports_analytics?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC"

MYSQL_PROPERTIES = {
    "user": "root",
    "password": "",  # الباسورد الافتراضي في XAMPP فاضي
    "driver": "com.mysql.cj.jdbc.Driver"
}

TABLE_MAPPING = {
    "apm": "metric_apm",
    "economy": "metric_economy",
    "objectives": "metric_objectives",
    "kd_ratio": "metric_kd_ratio",
    "momentum": "metric_momentum",
    "zone_efficiency": "metric_zone_efficiency",
    "player_streaks": "metric_player_streaks",
}

def mysql_result_handler(metric_key: str, result_df: DataFrame, batch_id: int) -> None:
    """Person 6 JDBC sink handler passed to process_microbatch."""
    if result_df.isEmpty():
        return

    table_name = TABLE_MAPPING.get(metric_key)
    if not table_name:
        print(f"[Person 6] Unknown metric key: {metric_key}")
        return

    df_to_write = result_df.withColumn("batch_id", F.lit(batch_id))

    if metric_key == "kd_ratio" and "team_name" not in df_to_write.columns:
        df_to_write = df_to_write.withColumn("team_name", F.lit(None).cast("string"))

    (df_to_write.write
        .format("jdbc")
        .option("url", MYSQL_URL)
        .option("dbtable", table_name)
        .option("user", MYSQL_PROPERTIES["user"])
        .option("password", MYSQL_PROPERTIES["password"])
        .option("driver", MYSQL_PROPERTIES["driver"])
        .mode("append")
        .save())

    print(f"[Person 6] Saved batch {batch_id} -> {table_name}")