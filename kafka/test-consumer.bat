@echo off
REM Shows only NEW messages arriving on match_raw (key + partition). Ctrl+C to stop.
cd /d C:\kafka
set KAFKA_HEAP_OPTS=-Xmx512M
bin\windows\kafka-console-consumer.bat --topic match_raw --bootstrap-server localhost:9092 --property print.key=true --property print.partition=true --property print.offset=true
