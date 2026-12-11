@echo off
cd /d "%~dp0"
if not exist dist\EmployeePerformanceSystem.jar call build.bat
java -jar dist\EmployeePerformanceSystem.jar
