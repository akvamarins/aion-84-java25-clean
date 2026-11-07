#!/bin/bash
cd "$(dirname "$0")/AL-Login"
java -Xms512m -Xmx1G -XX:+UseG1GC -jar target/AL-Login-*.jar
