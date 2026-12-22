@echo off
chcp 65001 >nul
title SD27 - Gercek Dunya Veritabani Kurulum
powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%~dp0kur.ps1"
if errorlevel 1 pause
