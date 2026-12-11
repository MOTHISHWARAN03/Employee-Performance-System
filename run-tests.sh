#!/bin/sh
# Compiles and runs the headless smoke tests.
set -e
cd "$(dirname "$0")"
rm -rf out out-test && mkdir -p out out-test
javac -encoding UTF-8 -d out $(find src -name '*.java')
javac -encoding UTF-8 -cp out -d out-test test/SmokeTest.java
java -cp out:out-test SmokeTest
