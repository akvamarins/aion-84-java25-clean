#!/bin/bash
# Prod profile - Linux 32GB+ - Java 21 ZGC Generational - for 8.4 online
cd "$(dirname "$0")/AL-Game"
java -Xms8G -Xmx16G \
  -XX:+UseZGC \
  -XX:+ZGenerational \
  -XX:+UseStringDeduplication \
  -XX:+AlwaysPreTouch \
  -XX:ZAllocationSpikeTolerance=5 \
  -Dfile.encoding=UTF-8 \
  -jar target/AL-Game-*.jar 2>&1 | tee ../logs/gs_prod.log
