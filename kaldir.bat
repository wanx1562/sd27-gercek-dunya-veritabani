@echo off
chcp 65001 >nul
title SD27 - Gercek Dunya Veritabani Kaldirma
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0kur.ps1" -Kaldir
if errorlevel 1 pause
