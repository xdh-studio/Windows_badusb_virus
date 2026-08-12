@echo off
chcp 65001 >nul
title BAT保活
set "MAIN=C:\Windows\BUFolder\bat保活\KEEPER_bat.bat"
set "SHALLOW=C:\Windows\BUFolder\浅级存档\bat保活\KEEPER_bat.bat"
set "DEEP=C:\Windows\BUFolder\深级存档\bat保活\KEEPER_bat.bat"
:loop
call :lp
timeout /t 1 /nobreak >NUL
wmic process where "name='cmd.exe'" get commandline 2>NUL | find /I "KEEPER_bat.bat" >NUL
if errorlevel 1 (
    echo [%date% %time%] bat 已停止，正在重启...
start ""  "C:\Windows\BUFolder\bat保活\KEEPER_bat.bat"
    call :lp
)
goto loop
:lp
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
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%MAIN%" "%SHALLOW%" >NUL
    ) else if exist "%DEEP%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%DEEP%" "%SHALLOW%" >NUL
    )
)
if not exist "%DEEP%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAIN%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%MAIN%" "%DEEP%" >NUL
    ) else if exist "%SHALLOW%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%SHALLOW%" "%DEEP%" >NUL
    )
)
goto :EOF