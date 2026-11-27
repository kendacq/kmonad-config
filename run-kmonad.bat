@echo off
title kmonad
mode con cols=70 lines=2
taskkill /F /IM "kmonad.exe" 2>nul
timeout /t 3 /nobreak >nul
echo Set WshShell = CreateObject("WScript.Shell") > "%temp%\run.vbs"
echo WshShell.Run "kmonad.exe config.kbd", 0, False >> "%temp%\run.vbs"
echo Set WshShell = Nothing >> "%temp%\run.vbs"
wscript.exe "%temp%\run.vbs"
del "%temp%\run.vbs"