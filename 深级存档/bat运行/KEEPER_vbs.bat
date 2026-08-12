@echo off
title VBS保活
setlocal enabledelayedexpansion
set "MAIN=C:\Windows\BUFolder\vbs运行\test.vbs"
set "SHALLOW=C:\Windows\BUFolder\浅级存档\vbs运行\test.vbs"
set "DEEP=C:\Windows\BUFolder\深级存档\vbs运行\test.vbs"
:loop
call :互相恢复
wmic process where "name='wscript.exe'" get commandline 2>NUL | find /I "vbs运行" >NUL
if errorlevel 1 (
    echo [%date% %time%] vbs运行 已停止，正在重启...
  C:\Windows\BUFolder\vbs运行\test.vbs
    call :互相恢复
)
timeout /t 3 /nobreak >NUL
goto loop
:互相恢复
if not exist "%MAIN%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOW%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOW%" "%MAIN%" >NUL
    ) else if exist "%DEEP%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEP%" "%MAIN%" >NUL
    )
)
if not exist "%SHALLOW%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAIN%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\vbs运行" 2>NUL
        copy /Y "%MAIN%" "%SHALLOW%" >NUL
    ) else if exist "%DEEP%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\vbs运行" 2>NUL
        copy /Y "%DEEP%" "%SHALLOW%" >NUL
    )
)
if not exist "%DEEP%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAIN%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\vbs运行" 2>NUL
        copy /Y "%MAIN%" "%DEEP%" >NUL
    ) else if exist "%SHALLOW%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\vbs运行" 2>NUL
        copy /Y "%SHALLOW%" "%DEEP%" >NUL
    )
)
goto :EOF