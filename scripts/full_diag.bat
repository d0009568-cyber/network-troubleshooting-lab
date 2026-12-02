@echo off
setlocal EnableExtensions
title Network Troubleshooting Lab

set "ROOT=%~dp0.."
set "REPORT_DIR=C:\NetToolkit\logs"
if not exist "%REPORT_DIR%" mkdir "%REPORT_DIR%"

for /f %%I in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMdd_HHmmss"') do set "STAMP=%%I"
if not defined STAMP set "STAMP=%DATE:~-4%%DATE:~4,2%%DATE:~7,2%_%TIME:~0,2%%TIME:~3,2%%TIME:~6,2%"
set "STAMP=%STAMP: =0%"
set "LOG=%REPORT_DIR%\network_diagnostic_%STAMP%.txt"

echo Network Troubleshooting Lab > "%LOG%"
echo Generated: %DATE% %TIME% >> "%LOG%"
echo Computer: %COMPUTERNAME% >> "%LOG%"
echo. >> "%LOG%"

echo [1] IP CONFIGURATION >> "%LOG%"
ipconfig /all >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [2] ROUTING TABLE >> "%LOG%"
route print >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [3] ARP TABLE >> "%LOG%"
arp -a >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [4] ACTIVE CONNECTIONS >> "%LOG%"
netstat -ano >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [5] GATEWAY CONNECTIVITY >> "%LOG%"
powershell -NoProfile -Command "$g=(Get-NetRoute -DestinationPrefix '0.0.0.0/0' -ErrorAction SilentlyContinue | Sort-Object RouteMetric | Select-Object -First 1 -ExpandProperty NextHop); if($g){'Default gateway: '+$g; ping -n 4 $g}else{'No default gateway route found.'}" >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [6] PUBLIC IP CONNECTIVITY (8.8.8.8) >> "%LOG%"
ping -n 4 8.8.8.8 >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [7] DNS RESOLUTION >> "%LOG%"
nslookup example.com >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo [8] TRACEROUTE >> "%LOG%"
tracert -d -h 15 -w 1000 8.8.8.8 >> "%LOG%" 2>&1
echo. >> "%LOG%"

echo Report created: "%LOG%"
start "" notepad "%LOG%"
endlocal
