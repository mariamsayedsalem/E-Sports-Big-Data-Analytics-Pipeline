# E-Sports-Elementary-Analytics-Big-Data-Project

## 1. Project Overview

A real-time analytics system that monitors and evaluates player and team performance in competitive multiplayer games (such as MOBA and tactical shooters) using game telemetry data.

The system processes match events and player telemetry to calculate performance metrics, analyze team efficiency, detect momentum changes, and identify standout player streaks.

## 2. Project Objectives

- Monitor player and team performance.
- Process game telemetry data in real time.
- Calculate player and team performance metrics.
- Analyze team efficiency across different map zones.
- Detect momentum swings during matches.
- Identify outstanding player performance and streaks.

## 3. Technologies

- **Java:** Data producer and streaming application development.
- **Apache Kafka:** Real-time data streaming and messaging.
- **Apache NiFi:** Data ingestion, ETL, and transformation.
- **Apache Spark Structured Streaming:** Real-time data processing and analytics.
- **MySQL:** Storage of processed data and analytical results.
- **Python:** Dataset exploration and preparation.

## 4. Project Metrics

The system aims to calculate the following metrics:

1. **Actions Per Minute (APM):** Measures the rate of recorded player actions per minute.
2. **Resource / Economy Analysis:** Tracks cash accumulation, spending, and equipment value.
3. **Objective Control Timestamps:** Tracks important objective events, such as bomb planting, defusing, and explosions.
4. **Elimination-to-Death Ratio:** Evaluates player performance using kills and deaths.
5. **Momentum Swings:** Tracks changes in team performance over time using windowed aggregations.
6. **Team Efficiency Across Map Zones:** Evaluates team activity and performance in different map areas.
7. **Standout Player Streaks:** Identifies impressive player performance sequences, such as consecutive eliminations.

## 5. Dataset

**Game:** Counter-Strike 2 (CS2)  
**Match:** Fluxo vs G2 – Map 1 – Dust2

The project uses historical match telemetry data containing:

- Events Data
- Player Ticks Data
- Player Information

The historical data is replayed at controlled intervals to simulate a live streaming environment.

## 6. System Architecture

The project follows a real-time data processing pipeline:

### Data Pipeline

```text
Historical CS2 Dataset (Parquet)
             |
             v
Java Producer / Replay Simulator
             |
             v
Apache Kafka (Raw Topic)
             |
             v
Apache NiFi (ETL Processing)
             |
             v
Apache Kafka (Processed Topic)
             |
             v
Apache Spark Structured Streaming
             |
             v
MySQL Database
```

### Component Responsibilities

| Component | Responsibility |
|---|---|
| Java Producer | Reads historical match data and publishes events gradually to Kafka. |
| Apache Kafka | Handles data streaming between pipeline components. |
| Apache NiFi | Cleans, validates, and transforms incoming telemetry data. |
| Apache Spark | Processes streaming data and calculates analytical metrics. |
| MySQL | Stores processed data and analytical results. |

### Spark Analytics Workflow

Spark Structured Streaming performs the following operations:

1. **Data Ingestion:** Consumes processed events from Kafka.
2. **Data Processing:** Validates and prepares incoming telemetry data.
3. **Metrics Calculation:** Calculates player and team performance metrics.
4. **Windowed Analytics:** Analyzes performance over time to detect momentum swings and player streaks.
5. **Data Storage:** Sends analytical results to MySQL.

## 7. Repository Structure

```text
esports-telemetry-analytics/
│
├── README.md
├── .gitignore
│
├── data/
│   ├── events.parquet
│   ├── ticks.parquet
│   └── player_info.parquet
│
├── producer/
│
├── kafka/
│
├── nifi/
│
├── spark/
│
└── database/
```

## 8. Dataset Adaptation Notes

- **APM:** Calculated as an event-based approximation because the dataset does not capture every player input.
- **Resource Accumulation:** CS2 uses Cash instead of Gold, so economy-related metrics are used.
- **Live Streaming:** Historical match data is replayed to simulate live data ingestion; it is not a direct live match API connection.
- **Map Zones:** Player coordinates are used to identify map areas and analyze team activity.
- **Team Side Switching:** Team identity (Fluxo/G2) is kept separate from the in-game side (T/CT), which changes during the match.

## 9. Team Members

Add team members and their responsibilities here.

## 10. Project Status

**Initial Setup / Development in Progress**
