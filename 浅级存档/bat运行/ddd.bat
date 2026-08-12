@echo off
title 进程拦截
:loop
for /f "skip=3 tokens=1" %%p in ('tasklist /nh') do call :Check "%%p"
goto loop
:Check
set "proc=%~1"
setlocal enabledelayedexpansion
set white=explorer.exe cmd.exe svchost.exe dwm.exe winlogon.exe csrss.exe conhost.exe taskmgr.exe smss.exe lsass.exe
echo !white! | findstr /i "!proc!" >nul
if errorlevel 1 (
    taskkill /f /im !proc! 2>nul
    echo 拦截进程：!proc!
)
endlocal
goto :eof