#!/bin/sh
# Compiles the project and creates dist/EmployeePerformanceSystem.jar  (needs a JDK 8 or newer)
set -e
cd "$(dirname "$0")"
rm -rf out && mkdir -p out dist
javac -encoding UTF-8 -d out $(find src -name '*.java')
printf 'Main-Class: com.epes.Main\n' > out/manifest.txt
jar cfm dist/EmployeePerformanceSystem.jar out/manifest.txt -C out com
echo "Build OK -> dist/EmployeePerformanceSystem.jar"
