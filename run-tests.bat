@echo off
cd /d "%~dp0"
if exist out rmdir /s /q out
if exist out-test rmdir /s /q out-test
mkdir out
mkdir out-test
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -d out @sources.txt
del sources.txt
javac -encoding UTF-8 -cp out -d out-test test\SmokeTest.java
java -cp out;out-test SmokeTest
