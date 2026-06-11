@echo off
title Library Management System - Setup Database
cd /d "%~dp0"
set MYSQL_BIN=C:\Program Files\MySQL\MySQL Server 8.4\bin

call "%~dp0start_mysql.bat" /silent

echo Creating database and tables...
"%MYSQL_BIN%\mysql.exe" -u root < "database\schema.sql"
echo Loading sample data...
"%MYSQL_BIN%\mysql.exe" -u root < "database\sample_data.sql"

echo.
echo Done. Database library_db is ready.
echo Now run: run_app.bat
pause
