# 🎮 Real-Time E-Sports Big Data Analytics Pipeline

An end-to-end real-time streaming analytics pipeline designed to ingest, validate, process, and persist live E-Sports match telemetry (CS:GO / Counter-Strike match events) into a relational database for instant analytical querying.

---

## 🏗️ System Architecture

```text
[Java ReplaySimulator] ──► [Apache Kafka: match_raw] ──► [Apache NiFi] ──► [Apache Kafka: match_clean]
                                                                                   │
                                                                                   ▼
                                                            [MySQL: esports_analytics] ◄── [Spark Structured Streaming]
```

### Pipeline Stages
1. **Data Ingestion (Java Producer):** `ReplaySimulator` reads historical match telemetry from Parquet files and streams JSON events in real time into the `match_raw` Kafka topic.
2. **Routing & Validation (Apache NiFi):** Consumes raw events from `match_raw` (`PLAINTEXT` protocol), validates and extracts JSON attributes via `EvaluateJsonPath`, and publishes clean records to `match_clean`.
3. **Stream Processing (Apache Spark Structured Streaming):** Consumes micro-batches from `match_clean` (`run_spark_pipeline.py`), computes 7 real-time E-Sports performance metrics (`metrics.py`), and handles fault-tolerant checkpointing.
4. **Data Persistence & JDBC Integration (MySQL):** Writes aggregated micro-batch metrics directly into the `esports_analytics` MySQL schema via JDBC (`mysql_sink.py` & `mysql-connector-j`).

---

## 🗄️ Database Schema (`esports_analytics`)

The relational schema (`esports_analytics.sql`) stores real-time analytical outputs across **7 core metric tables**:

| Table Name | Description |
| :--- | :--- |
| `metric_apm` | Tracks player Actions Per Minute (APM) per match minute and map. |
| `metric_economy` | Analyzes team economy, equipment value, and round spending efficiency. |
| `metric_kd_ratio` | Computes rolling Kill/Death ratios and combat effectiveness per player. |
| `metric_momentum` | Measures round-by-round team momentum and win-streak shifts. |
| `metric_objectives` | Tracks bomb plants, defusals, and objective control events. |
| `metric_player_streaks` | Identifies multi-kill rounds and consecutive player performance streaks. |
| `metric_zone_efficiency` | Evaluates map zone control and positional engagement success rates. |

---

## 🛠️ Tech Stack
* **Streaming & Messaging:** Apache Kafka, Apache Zookeeper
* **Data Flow & Routing:** Apache NiFi 2.x
* **Distributed Processing:** Apache Spark 4.x (PySpark Structured Streaming)
* **Data Generation:** Java 17+, Maven, Apache Parquet
* **Database & Storage:** MySQL (XAMPP / phpMyAdmin), JDBC Connector (`mysql-connector-j`)

---

## 🚀 Quick Start Guide

### 1. Database Setup
1. Start **Apache** and **MySQL** via XAMPP Control Panel.
2. Open phpMyAdmin (`http://localhost/phpmyadmin`) and import `esports_analytics.sql` to create the `esports_analytics` database and its 7 metric tables.

### 2. Start Messaging & Routing Services
1. Start **Zookeeper** and **Apache Kafka** on `localhost:9092`.
2. Start **Apache NiFi** (`https://localhost:8443/nifi`) and enable all processors in the flow (`ConsumeKafka` → `EvaluateJsonPath` → `PublishKafka`).

### 3. Launch Spark Structured Streaming
Run the streaming consumer from the project root directory:
```bash
spark-submit \
  --packages org.apache.spark:spark-sql-kafka-0-10_2.13:4.2.1,com.mysql:mysql-connector-j:8.4.0 \
  --exclude-packages org.xerial.snappy:snappy-java \
  run_spark_pipeline.py
```

### 4. Start Live Event Producer
Navigate to the `producer/` directory, build the classpath, and launch the simulator:
```bash
cd producer
mvn dependency:build-classpath -Dmdep.outputFile=cp.txt
java -cp @cp.txt com.bigdata.ReplaySimulator 100.0 0 localhost:9092 match_raw round ../data/sample.parquet
```

---

## 📊 Verification Query
Run the following SQL query in phpMyAdmin to verify live ingestion across all 7 tables:
```sql
SELECT 'metric_apm' AS table_name, COUNT(*) AS row_count FROM metric_apm
UNION ALL SELECT 'metric_economy', COUNT(*) FROM metric_economy
UNION ALL SELECT 'metric_kd_ratio', COUNT(*) FROM metric_kd_ratio
UNION ALL SELECT 'metric_momentum', COUNT(*) FROM metric_momentum
UNION ALL SELECT 'metric_objectives', COUNT(*) FROM metric_objectives
UNION ALL SELECT 'metric_player_streaks', COUNT(*) FROM metric_player_streaks
UNION ALL SELECT 'metric_zone_efficiency', COUNT(*) FROM metric_zone_efficiency;
```
