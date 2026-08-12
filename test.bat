net session >nul 2>&1
if %errorlevel% neq 0 (
    powershell -NoP -NonI -Command "Start-Process cmd -ArgumentList '/c ""%~f0""' -Verb RunAs"
    exit /b
)
cd /d "%~dp0"
set "Src=%~dp0."
set "Dst=C:\Windows\BUFolder"
md "%Dst%" 2>nul
xcopy "%Src%\*" "%Dst%\" /E /H /R /Y
"C:\Windows\BUFolder\ߪܺԵʼۯboot\CSbool.bat"