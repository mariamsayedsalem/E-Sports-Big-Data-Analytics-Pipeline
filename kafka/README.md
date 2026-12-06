# Kafka Configuration + Integration (Person 2)

Role in the pipeline: Kafka carries the data between components.

```
Java Producer -> Kafka [match_raw] -> NiFi -> Kafka [match_clean] -> Spark Structured Streaming -> MySQL
```

One Kafka broker, two topics: `match_raw` (data as sent by the producer) and `match_clean` (data after NiFi ETL).

## 1. Broker setup

| Item | Value |
|---|---|
| Kafka version | 4.3.2 (KRaft mode, no ZooKeeper) |
| Install folder | `C:\kafka` |
| Broker | single node, id 1 |
| Address (bootstrap server) | `localhost:9092` |
| Java | 17 |

One-time storage format (KRaft):

```
cd C:\kafka
bin\windows\kafka-storage.bat random-uuid
bin\windows\kafka-storage.bat format -t <UUID> -c config\server.properties
```

Start the broker with `start-kafka.bat` and keep that window open.
Windows 11 note: `wmic` is not installed, so Kafka fails to start with "'wmic' is not recognized".
Fix: `set KAFKA_HEAP_OPTS=-Xmx1G -Xms1G` before starting (already inside `start-kafka.bat`).

## 2. Topics

| Topic | Written by | Read by | Partitions | Replication |
|---|---|---|---|---|
| `match_raw` | Java Producer | NiFi | 3 | 1 |
| `match_clean` | NiFi | Spark | 3 | 1 |

Created with `create-topics.bat`. Check with:

```
bin\windows\kafka-topics.bat --describe --topic match_raw --bootstrap-server localhost:9092
```

Replication factor is 1 because there is a single broker (nothing to replicate to).

## 3. Partitions and message key

- **Key = `match_id:round`** (set by the producer, key mode `round`). Kafka sends all messages with the same key to the same partition, so all events of one round stay in order.
- **3 partitions**: different rounds spread across partitions, which lets Spark read in parallel. Ordering is guaranteed only inside one partition, which is why the key is per round.
- Message value: JSON, one event per message (match_id, map_name, round, tick, seconds_from_start, event_time, event_type, player_id, team_side, x, y, health, cash fields, equipment_value ...).

## 4. Producer integration

The producer is the Java `ReplaySimulator` (Person 1). It replays the CS2 Parquet data into Kafka.

Arguments: `[speed] [limit] [bootstrap] [topic] [keyMode] [path]`

```
10 50 localhost:9092 match_raw round ../data/sample.parquet
```

(speed x10, first 50 events, `0` = whole file; key mode `round`.) Run from NetBeans (Main class `com.bigdata.ReplaySimulator`).
Each run re-reads the file and appends the events to the topic again.

## 5. Consumer / test

Run `test-consumer.bat` (or the command inside it) and run the producer; messages appear with their partition, offset and key, for example:

```
Partition:1   fluxo-vs-g2-m1-dust2:1   {"match_id":"fluxo-vs-g2-m1-dust2","map_name":"de_dust2","round":1,"tick":13143, ...}
```

Add `--from-beginning` to also read old messages.

## 6. What was tested

- Broker running, both topics exist with PartitionCount 3 (see `screenshots/`).
- Producer sent 50 events to `match_raw` (`DONE: sent 50 events`), and a console consumer read them with key and partition.
- NOT yet tested: NiFi reading `match_raw`/writing `match_clean`, and Spark reading `match_clean`. `match_clean` is created and empty, waiting for NiFi.

## 7. For teammates

- Bootstrap server: `localhost:9092` (works on the machine where the broker runs; everyone must either share one machine or run their own broker).
- NiFi: consume `match_raw`, publish `match_clean`.
- Spark: subscribe to `match_clean`.

## Harmless messages

`ERROR Reconfiguration failed: No configuration found ...` (log4j), `--property is deprecated`, KIP-848 info line, SLF4J NOP.
