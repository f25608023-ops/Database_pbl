@echo off
title Library Management System
cd /d "%~dp0"

call "%~dp0start_mysql.bat" /silent
python -m pip install -r requirements.txt -q
cd app
python main.py
if errorlevel 1 pause
