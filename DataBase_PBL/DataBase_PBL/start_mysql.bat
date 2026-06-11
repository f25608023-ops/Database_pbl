@echo off
title Library Management System - MySQL
set MYSQL_BIN=C:\Program Files\MySQL\MySQL Server 8.4\bin
set DATA_DIR=%~dp0mysql_data

if not exist "%MYSQL_BIN%\mysqld.exe" (
    echo Install MySQL 8.4 or edit MYSQL_BIN path in this file.
    pause
    exit /b 1
)

if not exist "%DATA_DIR%" (
    mkdir "%DATA_DIR%"
    "%MYSQL_BIN%\mysqld.exe" --initialize-insecure --datadir="%DATA_DIR%"
)

"%MYSQL_BIN%\mysql.exe" -u root -e "SELECT 1" >nul 2>&1
if %errorlevel%==0 goto :done

start "" /B "%MYSQL_BIN%\mysqld.exe" --datadir="%DATA_DIR%" --port=3306
timeout /t 6 /nobreak >nul

:done
if /I not "%1"=="/silent" (
    "%MYSQL_BIN%\mysql.exe" -u root -e "SELECT 'MySQL running' AS status;"
    pause
)
