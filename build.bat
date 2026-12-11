@echo off
REM Compiles the project and creates dist\EmployeePerformanceSystem.jar (needs a JDK 8 or newer)
cd /d "%~dp0"
if exist out rmdir /s /q out
mkdir out
mkdir dist 2>nul
dir /s /b src\*.java > sources.txt
javac -encoding UTF-8 -d out @sources.txt
if errorlevel 1 (del sources.txt & echo Build FAILED & exit /b 1)
del sources.txt
echo Main-Class: com.epes.Main> out\manifest.txt
jar cfm dist\EmployeePerformanceSystem.jar out\manifest.txt -C out com
echo Build OK - dist\EmployeePerformanceSystem.jar
