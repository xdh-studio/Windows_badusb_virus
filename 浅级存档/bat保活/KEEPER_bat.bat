@echo off
chcp 65001 >nul
title BAT保活

::保活+备份自恢复
set "MAINa=C:\Windows\BUFolder\bat保活\KEEPER_bat-f.bat"
set "SHALLOWa=C:\Windows\BUFolder\浅级存档\bat保活\KEEPER_bat-f.bat"
set "DEEPa=C:\Windows\BUFolder\深级存档\bat保活\KEEPER_bat-f.bat"

set "MAINb=C:\Windows\BUFolder\bat运行\ddd.bat"
set "SHALLOWb=C:\Windows\BUFolder\浅级存档\bat运行\ddd.bat"
set "DEEPb=C:\Windows\BUFolder\深级存档\bat运行\ddd.bat"

set "MAINc=C:\Windows\BUFolder\bat运行\KEEPER_vbs.bat"
set "SHALLOWc=C:\Windows\BUFolder\浅级存档\bat运行\KEEPER_vbs.bat"
set "DEEPc=C:\Windows\BUFolder\深级存档\bat运行\KEEPER_vbs.bat"

::备份自恢复
set "MAINd=C:\Windows\BUFolder\bat保活\KEEPER_bat.bat"
set "SHALLOWd=C:\Windows\BUFolder\浅级存档\bat保活\KEEPER_bat.bat"
set "DEEPd=C:\Windows\BUFolder\深级存档\bat保活\KEEPER_bat.bat"

set "MAINe=C:\Windows\BUFolder\开机初始化boot\CSbool.bat"
set "SHALLOWe=C:\Windows\BUFolder\浅级存档\开机初始化boot\CSbool.bat"
set "DEEPe=C:\Windows\BUFolder\深级存档\开机初始化boot\CSbool.bat"

:loop
call :lp
timeout /t 1 /nobreak >NUL
wmic process where "name='cmd.exe'" get commandline 2>NUL | find /I "KEEPER_bat.bat" >NUL
if errorlevel 1 (
    echo [%date% %time%] KEEPER_bat 已停止，正在重启...
start ""  "C:\Windows\BUFolder\bat保活\KEEPER_bat-f.bat"
    call :lp
)
timeout /t 1 /nobreak >NUL
wmic process where "name='cmd.exe'" get commandline 2>NUL | find /I "ddd.bat" >NUL
if errorlevel 1 (
    echo [%date% %time%] ddd 已停止，正在重启...
start ""  "C:\Windows\BUFolder\bat运行\ddd.bat"
    call :lp
)
timeout /t 1 /nobreak >NUL
wmic process where "name='cmd.exe'" get commandline 2>NUL | find /I "KEEPER_vbs.bat" >NUL
if errorlevel 1 (
    echo [%date% %time%] KEEPER_vbs 已停止，正在重启...
start ""  "C:\Windows\BUFolder\bat运行\KEEPER_vbs.bat"
    call :lp
)
goto loop
:lp
::a
if not exist "%MAINa%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOWa%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOWa%" "%MAINa%" >NUL
    ) else if exist "%DEEPa%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEPa%" "%MAINa%" >NUL
    )
)
if not exist "%SHALLOWa%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAINa%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%MAINa%" "%SHALLOWa%" >NUL
    ) else if exist "%DEEPa%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%DEEPa%" "%SHALLOWa%" >NUL
    )
)
if not exist "%DEEPa%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAINa%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%MAINa%" "%DEEPa%" >NUL
    ) else if exist "%SHALLOWa%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%SHALLOWa%" "%DEEPa%" >NUL
    )
)
::b
if not exist "%MAINb%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOWb%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOWb%" "%MAINb%" >NUL
    ) else if exist "%DEEPb%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEPb%" "%MAINb%" >NUL
    )
)
if not exist "%SHALLOWb%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAINb%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat运行" 2>NUL
        copy /Y "%MAINb%" "%SHALLOWb%" >NUL
    ) else if exist "%DEEPb%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat运行" 2>NUL
        copy /Y "%DEEPb%" "%SHALLOWb%" >NUL
    )
)
if not exist "%DEEPb%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAINb%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat运行" 2>NUL
        copy /Y "%MAINb%" "%DEEPb%" >NUL
    ) else if exist "%SHALLOWb%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat运行" 2>NUL
        copy /Y "%SHALLOWb%" "%DEEPb%" >NUL
    )
)
::c
if not exist "%MAINc%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOWc%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOWc%" "%MAINc%" >NUL
    ) else if exist "%DEEPc%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEPc%" "%MAINc%" >NUL
    )
)
if not exist "%SHALLOWc%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAINc%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat运行" 2>NUL
        copy /Y "%MAINc%" "%SHALLOWc%" >NUL
    ) else if exist "%DEEPc%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat运行" 2>NUL
        copy /Y "%DEEPc%" "%SHALLOWc%" >NUL
    )
)
if not exist "%DEEPc%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAINc%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat运行" 2>NUL
        copy /Y "%MAINc%" "%DEEPc%" >NUL
    ) else if exist "%SHALLOWc%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat运行" 2>NUL
        copy /Y "%SHALLOWc%" "%DEEPc%" >NUL
    )
)
::d
if not exist "%MAINd%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOWd%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOWd%" "%MAINd%" >NUL
    ) else if exist "%DEEPd%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEPd%" "%MAINd%" >NUL
    )
)
if not exist "%SHALLOWd%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAINd%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%MAINd%" "%SHALLOWd%" >NUL
    ) else if exist "%DEEPd%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\bat保活" 2>NUL
        copy /Y "%DEEPd%" "%SHALLOWd%" >NUL
    )
)
if not exist "%DEEPd%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAINd%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%MAINd%" "%DEEPd%" >NUL
    ) else if exist "%SHALLOWd%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\bat保活" 2>NUL
        copy /Y "%SHALLOWd%" "%DEEPd%" >NUL
    )
)
::e
if not exist "%MAINe%" (
    echo [%date% %time%] 主程序丢失！
    if exist "%SHALLOWe%" (
        echo 从浅级存档恢复主程序...
        copy /Y "%SHALLOWe%" "%MAINe%" >NUL
    ) else if exist "%DEEPe%" (
        echo 从深级存档恢复主程序...
        copy /Y "%DEEPe%" "%MAINe%" >NUL
    )
)
if not exist "%SHALLOWe%" (
    echo [%date% %time%] 浅级存档丢失！
    if exist "%MAINe%" (
        echo 从主程序恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\开机初始化boot" 2>NUL
        copy /Y "%MAINe%" "%SHALLOWe%" >NUL
    ) else if exist "%DEEPe%" (
        echo 从深级存档恢复浅级存档...
        mkdir "C:\Windows\BUFolder\浅级存档\开机初始化boot" 2>NUL
        copy /Y "%DEEPe%" "%SHALLOWe%" >NUL
    )
)
if not exist "%DEEPe%" (
    echo [%date% %time%] 深级存档丢失！
    if exist "%MAINe%" (
        echo 从主程序恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\开机初始化boot" 2>NUL
        copy /Y "%MAINe%" "%DEEPe%" >NUL
    ) else if exist "%SHALLOWe%" (
        echo 从浅级存档恢复深级存档...
        mkdir "C:\Windows\BUFolder\深级存档\开机初始化boot" 2>NUL
        copy /Y "%SHALLOWe%" "%DEEPe%" >NUL
    )
)
goto :EOF