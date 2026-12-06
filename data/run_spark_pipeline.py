from pyspark.sql import SparkSession
from pyspark.sql.types import StructType, StringType, IntegerType, DoubleType, BooleanType
from streaming import parse_kafka_value, process_microbatch
from mysql_sink import mysql_result_handler

match_schema = (StructType()
    .add("match_id", StringType(), True)
    .add("map_name", StringType(), True)
    .add("round", IntegerType(), True)
    .add("tick", IntegerType(), True)
    .add("seconds_from_start", DoubleType(), True)
    .add("event_time", StringType(), True)
    .add("event_type", StringType(), True)
    .add("player_id", StringType(), True)
    .add("attacker_id", StringType(), True)
    .add("team_side", StringType(), True)
    .add("weapon", StringType(), True)
    .add("is_headshot", BooleanType(), True)
    .add("damage_taken", DoubleType(), True)
    .add("bomb_site_index", IntegerType(), True)
    .add("round_end_code", StringType(), True)
    .add("x", DoubleType(), True)
    .add("y", DoubleType(), True)
    .add("health", DoubleType(), True)
    .add("total_cash_earned", DoubleType(), True)
    .add("total_cash_spent", DoubleType(), True)
    .add("cash_spent_this_round", DoubleType(), True)
    .add("equipment_value", DoubleType(), True)
)

def main():
    spark = (SparkSession.builder
        .appName("EsportsAnalyticsFullPipeline")
        .master("local[*]")
        .config("spark.sql.shuffle.partitions", "4")
        .getOrCreate())

    spark.sparkContext.setLogLevel("WARN")

    kafka_stream = (spark.readStream
        .format("kafka")
        .option("kafka.bootstrap.servers", "localhost:9092")
        .option("subscribe", "match_clean")
        .option("startingOffsets", "earliest")
        .load())

    print("=== Connected to Kafka topic: match_clean ===")

    parsed_df = parse_kafka_value(kafka_stream, match_schema)

    query = (parsed_df.writeStream
        .foreachBatch(lambda batch_df, batch_id: process_microbatch(
            batch_df,
            batch_id,
            result_handler=mysql_result_handler
        ))
        .option("checkpointLocation", "D:/E-Sports-Elementary-Analytics-Big-Data-Project-main/checkpoints/esports_mysql")
        .start())

    query.awaitTermination()

if __name__ == "__main__":
    main()