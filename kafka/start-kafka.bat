@echo off
REM Starts the Kafka broker (KRaft mode). Keep this window open while working.
REM wmic is missing on Windows 11, so we set the heap size manually.
cd /d C:\kafka
set KAFKA_HEAP_OPTS=-Xmx1G -Xms1G
bin\windows\kafka-server-start.bat config\server.properties
