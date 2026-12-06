
package com.esports;

import org.apache.spark.sql.SparkSession;
import org.apache.spark.sql.Dataset;
import org.apache.spark.sql.Row;
import org.apache.spark.sql.types.StructType;
import org.apache.spark.sql.types.DataTypes;

import static org.apache.spark.sql.functions.*;

public class SparkStreamingApp {

    public static void main(String[] args) throws Exception {

        SparkSession spark = SparkSession.builder()
                .appName("EsportsStreamingIngestion")
                .master("local[*]")
                .config("spark.sql.shuffle.partitions", "4")
                .getOrCreate();

        spark.sparkContext().setLogLevel("WARN");

        // 1. Define JSON Schema
        StructType schema = new StructType()
                .add("match_id", DataTypes.StringType, true)
                .add("map_name", DataTypes.StringType, true)
                .add("round", DataTypes.IntegerType, true)
                .add("tick", DataTypes.IntegerType, true)
                .add("seconds_from_start", DataTypes.DoubleType, true)
                .add("event_time", DataTypes.StringType, true)
                .add("event_type", DataTypes.StringType, true)
                .add("player_id", DataTypes.StringType, true)
                .add("attacker_id", DataTypes.StringType, true)
                .add("team_side", DataTypes.StringType, true)
                .add("weapon", DataTypes.StringType, true)
                .add("is_headshot", DataTypes.BooleanType, true)
                .add("damage_taken", DataTypes.DoubleType, true)
                .add("bomb_site_index", DataTypes.IntegerType, true)
                .add("round_end_code", DataTypes.IntegerType, true)
                .add("x", DataTypes.DoubleType, true)
                .add("y", DataTypes.DoubleType, true)
                .add("health", DataTypes.DoubleType, true)
                .add("total_cash_earned", DataTypes.DoubleType, true)
                .add("total_cash_spent", DataTypes.DoubleType, true)
                .add("cash_spent_this_round", DataTypes.DoubleType, true)
                .add("equipment_value", DataTypes.DoubleType, true);

        // 2. Read from Kafka
        Dataset<Row> kafkaStream = spark.readStream()
                .format("kafka")
                .option("kafka.bootstrap.servers", "localhost:9092")
                .option("subscribe", "match_clean")
                .option("startingOffsets", "earliest")
                .load();

        System.out.println("Connected to Kafka topic: match_clean");

        // 3. Convert JSON strings into structured columns
        Dataset<Row> parsedData = kafkaStream
                .selectExpr("CAST(value AS STRING) AS message_value")
                .select(from_json(col("message_value"), schema).as("data"))
                .select("data.*")
                .filter(col("match_id").isNotNull());

        // 4. Convert event_time into timestamp
        Dataset<Row> eventData = parsedData
                .withColumn("event_time", to_timestamp(col("event_time")));

        // 5. Apply watermark and one-minute event-time windows
        Dataset<Row> windowedData = eventData
                .withWatermark("event_time", "2 minutes")
                .groupBy(
                        window(col("event_time"), "1 minute"),
                        col("match_id"),
                        col("event_type")
                )
                .count();

        // 6. Start streaming with a persistent checkpoint
        windowedData.writeStream()
                .format("console")
                .outputMode("update")
                .option("truncate", "false")
                .option("checkpointLocation",
                        "file:///C:/Users/User/SparkStreamingIngestion/checkpoints/spark-ingestion-test")
                .start()
                .awaitTermination();
    }
}
