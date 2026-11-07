#!/bin/bash
# Dev profile - MacBook Pro i9 2019 - Java 21 G1GC
cd "$(dirname "$0")/AL-Game"
java -Xms2G -Xmx4G \
  -XX:+UseG1GC \
  -XX:MaxGCPauseMillis=100 \
  -XX:+UseStringDeduplication \
  -XX:ParallelGCThreads=4 \
  -XX:ConcGCThreads=2 \
  -Dfile.encoding=UTF-8 \
  -jar target/AL-Game-*.jar 2>&1 | tee ../logs/gs_mac.log
