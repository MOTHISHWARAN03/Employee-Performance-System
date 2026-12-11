#!/bin/sh
# Starts the application. Data is stored in ./data/epes.dat
cd "$(dirname "$0")"
[ -f dist/EmployeePerformanceSystem.jar ] || ./build.sh
java -jar dist/EmployeePerformanceSystem.jar
