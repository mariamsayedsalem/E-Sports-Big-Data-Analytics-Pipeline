@echo off
REM Creates the two pipeline topics with 3 partitions each (run once, broker must be running).
cd /d C:\kafka
set KAFKA_HEAP_OPTS=-Xmx512M
call bin\windows\kafka-topics.bat --create --if-not-exists --topic match_raw   --partitions 3 --replication-factor 1 --bootstrap-server localhost:9092
call bin\windows\kafka-topics.bat --create --if-not-exists --topic match_clean --partitions 3 --replication-factor 1 --bootstrap-server localhost:9092
call bin\windows\kafka-topics.bat --list --bootstrap-server localhost:9092
pause
