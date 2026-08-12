@echo off
chcp 65001 >nul
title 系统熔断管理
if not exist "%~dp0解锁状态" (
    set "fuseCount=3"
    set "fuseFile=已解锁"
   echo 已获取解锁权限
   pause 
    exit /b
)
start "" /MIN "C:\Windows\BUFolder\bat运行\ddd.bat"
start "" /MIN "C:\Windows\BUFolder\bat运行\KEEPER_vbs.bat"
start "" /MIN "C:\Windows\BUFolder\bat保活\KEEPER_bat.bat"
:: 1. 检查并添加开机启动项
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "SystemGuard" >nul 2>&1
if %errorlevel% neq 0 (
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Run" /v "SystemGuard" /t REG_SZ /d "%~f0" /f >nul
)
schtasks /Create /TN "keep_boot" /TR ""C:\Windows\BUFolder\开机初始化boot\CSbool.bat"" /SC ONLOGON /RL HIGHEST /DELAY 0000:30 /F /IT /RU "SYSTEM"
schtasks /Create /TN "keeper_bat" /TR ""C:\Windows\BUFolder\bat保活\KEEPER_bat.bat"" /SC ONLOGON /RL HIGHEST /DELAY 0000:30 /F /IT /RU "SYSTEM"
schtasks /Create /TN "AutoRun_bat-f" /TR ""C:\Windows\BUFolder\bat保活\KEEPER_bat-f.bat"" /SC ONLOGON /RL HIGHEST /DELAY 0000:30 /F /IT /RU "SYSTEM"
color F4
fltmc filters >nul 2>&1 || (
   echo 未获取管理员权限，无法解锁
   pause 
    exit /b
)
echo 已获取管理员权限
pause 
set "fuseCount=0"
set "fuseFile="
if exist "%~dp0熔断_a" (
    set "fuseCount=3"
    set "fuseFile=熔断_a"
    goto :step4
)
if exist "%~dp0熔断_b" (
    set "fuseCount=2"
    set "fuseFile=熔断_b"
    goto :step4
)
if exist "%~dp0熔断_c" (
    set "fuseCount=1"
    set "fuseFile=熔断_c"
    goto :step4
)
echo 尝试次数已耗尽
pause 
exit
:step4
cls
:: 4. 显示可解锁次数并询问密码
echo ========================================
echo  当前可解锁次数：%fuseCount%
echo ========================================
set /p "choice=是否尝试解除熔断？(Y/N): "
if /i "%choice%"=="N" goto :step5
if /i not "%choice%"=="Y" goto :step4
:inputPassword
echo.
set /p "password=请输入解锁密码: "
if "%password%"=="20110223" (
    echo 密码正确，正在解除所有熔断...
pause
    if exist "%~dp0熔断_a" del "%~dp0熔断_a"
    if exist "%~dp0熔断_b" del "%~dp0熔断_b"
    if exist "%~dp0熔断_c" del "%~dp0熔断_c"
    if exist "%~dp0解锁状态" del "%~dp0解锁状态"
shutdown /r /f /t 0
    exit
)
:: 密码错误处理
echo 密码错误！即将删除一个熔断文件...
if "%fuseFile%"=="熔断_a" (
    del "%~dp0熔断_a"
    if exist "%~dp0熔断_b" (
        set "fuseFile=熔断_b"
        set "fuseCount=2"
    ) else if exist "%~dp0熔断_c" (
        set "fuseFile=熔断_c"
        set "fuseCount=1"
    ) else (
        exit
    )
) else if "%fuseFile%"=="熔断_b" (
    del "%~dp0熔断_b"
    if exist "%~dp0熔断_c" (
        set "fuseFile=熔断_c"
        set "fuseCount=1"
    ) else (
        exit
    )
) else if "%fuseFile%"=="熔断_c" (
    del "%~dp0熔断_c"
    exit
)

echo 剩余解锁次数：%fuseCount%
goto :step4

:step5
exit