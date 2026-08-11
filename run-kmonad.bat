@echo off
taskkill /F /IM "kmonad.exe" 2>nul
echo Set WshShell = CreateObject("WScript.Shell") > "%temp%\run.vbs"
echo WshShell.Run "kmonad.exe config.kbd", 0, False >> "%temp%\run.vbs"
echo Set WshShell = Nothing >> "%temp%\run.vbs"
wscript.exe "%temp%\run.vbs"
del "%temp%\run.vbs"   