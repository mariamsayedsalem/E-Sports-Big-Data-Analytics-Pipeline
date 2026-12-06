\# DATA CONTRACT – E-Sports Streaming Analytics



\## 1. Purpose



This document defines the data format delivered by the Spark Streaming Ingestion module to the Spark Analytics stage.



Its purpose is to ensure that the ingestion and analytics components use the same schema and understand the meaning and limitations of each field.



\*\*Pipeline:\*\*



`Python Data Preparation → Java Producer → Kafka (match\_raw) → NiFi ETL → Kafka (match\_clean) → Spark Streaming Ingestion → Spark Analytics`



The Spark Ingestion module reads JSON messages from `match\_clean`, parses them into structured columns, and converts `event\_time` into a Spark timestamp.



The structured dataset before any aggregation is the intended input for the analytics stage.



\---



\## 2. Data Source and Preparation



The input data is prepared by Person 1 using Python and Pandas from the CS2 match dataset:



\- `fluxo-vs-g2-m1-dust2\_events.parquet`

\- `fluxo-vs-g2-m1-dust2\_ticks.parquet`



The `player\_info.parquet` file is not currently included in the prepared output.



The Python preparation process:



1\. Selects relevant event types.

2\. Extracts player snapshots every 10 seconds from tick data.

3\. Keeps snapshots for alive players only (`health > 0`).

4\. Combines event records and snapshot records.

5\. Generates a simulated event timeline.

6\. Exports the prepared data as `sample.jsonl` and `sample.parquet`.



\*\*Prepared sample information:\*\*



| Property | Value |

|---|---|

| Match ID | `fluxo-vs-g2-m1-dust2` |

| Map | `de\_dust2` |

| Total records | 4,868 |

| Selected rounds | 1, 2, 3, 4, 5, 7, 10, 11, 12, 16, 18 |

| Snapshot interval | 10 seconds |

| Tick rate | 64 ticks/second |

| Maximum target rows | 5,000 |



This is a selected sample of one match, not the complete original match dataset.



\---



\## 3. Data Format



The data is transmitted as JSON records, with one JSON object per line.



The Spark ingestion module reads the Kafka `value` field, casts it to a string, and parses it using a predefined Spark `StructType` schema.



The prepared dataset contains \*\*22 columns\*\*.



\## 4. Schema Definition



| # | Column | Spark Data Type | Description |

|---:|---|---|---|

| 1 | `match\_id` | StringType | Unique match identifier |

| 2 | `map\_name` | StringType | Map name |

| 3 | `round` | IntegerType | Round number |

| 4 | `tick` | IntegerType | Game tick associated with the record |

| 5 | `seconds\_from\_start` | DoubleType | Simulated elapsed time from the beginning of the match timeline |

| 6 | `event\_time` | StringType → TimestampType | Event timestamp used for event-time processing |

| 7 | `event\_type` | StringType | Type of event or snapshot |

| 8 | `player\_id` | StringType | Anonymized player identifier |

| 9 | `attacker\_id` | StringType | Anonymized attacker identifier, when applicable |

| 10 | `team\_side` | StringType | Player's side: `T` or `CT`, when available |

| 11 | `weapon` | StringType | Weapon associated with the event |

| 12 | `is\_headshot` | BooleanType | Indicates whether a kill or hit was a headshot, when available |

| 13 | `damage\_taken` | DoubleType | Damage taken during a player-hurt event |

| 14 | `bomb\_site\_index` | IntegerType | Bomb site identifier, when available |

| 15 | `round\_end\_code` | IntegerType | Round-end result code, when available |

| 16 | `x` | DoubleType | Player's X coordinate |

| 17 | `y` | DoubleType | Player's Y coordinate |

| 18 | `health` | DoubleType | Player's health |

| 19 | `total\_cash\_earned` | DoubleType | Player's cumulative cash earned |

| 20 | `total\_cash\_spent` | DoubleType | Player's cumulative cash spent |

| 21 | `cash\_spent\_this\_round` | DoubleType | Cash spent during the current round |

| 22 | `equipment\_value` | DoubleType | Player's equipment value |



All fields are nullable in the Spark schema because not every record contains every field.



\*\*Important type-validation note:\*\* `bomb\_site\_index` and `round\_end\_code` originate from Pandas columns that may use floating-point representation because of missing values. Their values are expected to be integer-valued, but the actual JSON-to-Spark conversion should be validated using the prepared sample before relying on these fields.



\---



\## 5. Record Types



The dataset contains two main record types.



\### A. Event Records



Event records describe actions or occurrences during the match.



Examples:



\- `weapon\_fire`

\- `player\_hurt`

\- `player\_death`

\- `bomb\_planted`



These records can contain:



\- `tick`

\- `round`

\- `event\_type`

\- `player\_id`

\- `attacker\_id`

\- `weapon`

\- `is\_headshot`

\- `damage\_taken`

\- `bomb\_site\_index`

\- `round\_end\_code`



\*\*Important:\*\* The current Python preparation function does not assign `team\_side` to event records. Therefore, `team\_side` is normally null for these records.



Position, health, and cash fields are also normally null for event records.



\### B. Snapshot Records



Snapshot records describe the state of an alive player at a sampled point in time.



Their `event\_type` is:



` snapshot `



Snapshot records contain:



\- `tick`

\- `round`

\- `player\_id`

\- `team\_side`

\- `x`

\- `y`

\- `health`

\- `total\_cash\_earned`

\- `total\_cash\_spent`

\- `cash\_spent\_this\_round`

\- `equipment\_value`



Snapshot records are generated every 10 seconds from the tick data, and only players with health greater than zero are included.



Event-specific fields such as `attacker\_id`, `weapon`, `is\_headshot`, and `damage\_taken` are normally null for snapshots.



\---



\## 6. Event Types Included



The Python preparation process filters the original events using a predefined list.



The resulting sample contains these event types:



| Event Type | Description |

|---|---|

| `weapon\_fire` | Player fires a weapon |

| `player\_jump` | Player jumps |

| `weapon\_zoom` | Player uses weapon zoom |

| `weapon\_reload` | Player reloads a weapon |

| `player\_hurt` | Player receives damage |

| `player\_death` | Player is eliminated |

| `bomb\_beginplant` | Bomb planting begins |

| `bomb\_planted` | Bomb is successfully planted |

| `bomb\_begindefuse` | Bomb defusing begins |

| `bomb\_defused` | Bomb is successfully defused |

| `bomb\_exploded` | Bomb explodes |

| `round\_end` | Round ends |

| `snapshot` | Sampled player-state record |



Not every event type occurs in every match or round.



\---



\## 7. Event-Time Handling



The `event\_time` field is generated during Python preparation.



The base timestamp is:



`2022-01-01T00:00:00`



The preparation process calculates elapsed time using:



`seconds\_from\_start = tick\_difference / 64 + accumulated\_round\_gaps`



A 10-second gap is added between selected rounds.



The resulting timestamp is formatted as an ISO-8601 string ending in `Z`, representing UTC.



\*\*Important:\*\* This is a simulated replay timeline generated from game ticks. It is not the original real-world match timestamp.



The Spark ingestion module converts this field into a Spark `TimestampType` and applies event-time processing.



Current ingestion configuration:



\- Event-time column: `event\_time`

\- Window duration in the diagnostic query: 1 minute

\- Watermark delay: 2 minutes

\- Checkpointing: enabled



The one-minute aggregation currently in the ingestion code is a diagnostic test, not a required final analytics aggregation.



\---



\## 8. Analytics Input and Field Availability



The following table identifies the fields available to support the analytics stage. The analytics definitions and calculations remain the responsibility of Person 5.



| Required Metric | Relevant Input Fields | Important Notes |

|---|---|---|

| APM | `event\_time`, `player\_id`, `event\_type` | Snapshot records should not automatically count as player actions. |

| Resource / Gold Accumulation Rate | `event\_time`, `player\_id`, `total\_cash\_earned` | Cash values are available in snapshots sampled every 10 seconds. |

| Objective Control Timestamps | `event\_time`, `event\_type`, `bomb\_site\_index`, `player\_id` | Objective events are available, but `team\_side` is not populated on event records. |

| Elimination-to-Death Ratios | `event\_time`, `event\_type`, `player\_id`, `attacker\_id`, `is\_headshot` | `player\_death` records provide victim and attacker identifiers when available. |

| Windowed Momentum Swings | `event\_time`, `event\_type`, `player\_id`, `attacker\_id` | The analytics stage must define its momentum scoring rules. |

| Map-Zone Team Efficiency | `x`, `y`, `team\_side`, `event\_time`, `player\_id` | Position and team-side information are available in snapshot records only. |

| Standout Streaks | `event\_time`, `player\_id`, `event\_type`, `attacker\_id` | The analytics stage must define the events and rules used to identify streaks. |



\### Important limitations for analytics



1\. `team\_side` is populated in snapshot records, not in the event records generated by the current Python preparation code.

2\. Position (`x`, `y`) and cash-related fields are available only in snapshot records.

3\. Snapshots are sampled every 10 seconds and include alive players only.

4\. The dataset contains selected rounds rather than the entire match.

5\. Some objective events are rare in this sample, so objective-based results should be interpreted accordingly.

6\. The analytics stage should define the exact calculation rules for each metric rather than assuming that all fields are present in every record.



If a metric requires a team identifier for an event record, the analytics stage may need to associate `player\_id` with the corresponding team using available snapshot information or an agreed player-to-team mapping.



\---



\## 9. Spark Ingestion Output



The Spark Streaming Ingestion module performs the following operations:



1\. Connects to Kafka topic `match\_clean`.

2\. Reads incoming Kafka messages.

3\. Converts the Kafka message value into a JSON string.

4\. Parses the JSON using the 22-column schema.

5\. Filters records with a null `match\_id`.

6\. Converts `event\_time` into a Spark timestamp.

7\. Applies event-time watermarking.

8\. Maintains checkpoint information.



The structured dataset after parsing and timestamp conversion is referred to as:



`eventData`



\*\*This is the intended analytics input because it preserves the original structured fields.\*\*



The current diagnostic aggregation is referred to as:



`windowedData`



It groups records by:



\- Window

\- `match\_id`

\- `event\_type`



It then calculates a count.



\*\*`windowedData` is not a replacement for `eventData`.\*\* It removes player-level, position, cash, and other detailed fields required by the analytics stage.



\---



\## 10. Integration Between Ingestion and Analytics



The analytics stage should consume the structured records defined in this contract.



The implementation can be integrated in either of these ways, depending on the team's agreed architecture:



\*\*Option A – Same Spark application\*\*



The analytics component receives the structured `eventData` Dataset directly from the ingestion component.



\*\*Option B – Separate Spark application\*\*



The analytics component independently reads the processed records from Kafka topic `match\_clean` and applies the same schema and timestamp conversion.



The final integration approach should be agreed upon between Person 4 and Person 5.



The important requirement is that the analytics stage receives the full structured records, not only the diagnostic `windowedData` aggregation.



\---



\## 11. Ownership and Responsibilities



| Component | Responsibility |

|---|---|

| Person 1 | Python data preparation and Java producer |

| Person 2 | Kafka configuration and integration |

| Person 3 | NiFi ETL and publishing processed records |

| Person 4 | Spark Structured Streaming ingestion, JSON parsing, schema, event-time handling, watermarking, and checkpointing |

| Person 5 | Analytics metrics and metric-specific windowed aggregations |

| Person 6 | MySQL database integration and storage |



This contract defines the data interface between Person 4 and Person 5. It does not transfer analytics calculations to Person 4.



\---



\## 12. Final Agreement



The Spark ingestion schema is designed to match the 22-column JSON structure generated by the Python preparation process.



The analytics stage should use the complete structured dataset and preserve the original fields required for player-level and team-level calculations.



Any changes to the field names, data types, or record structure should be communicated between the preparation, ingestion, and analytics components before implementation.

