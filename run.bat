@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul

if "%~1"=="" goto usage

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 "%~dp0run.py" %*
) else (
    python "%~dp0run.py" %*
)
set "run_result=%errorlevel%"
echo.
if not "%run_result%"=="0" echo Command failed. Exit code: %run_result%
pause
exit /b %run_result%

:usage
echo UVM 18 assembler and interpreter
echo.
echo Examples:
echo   run.bat assemble examples\and.csv program.bin --test
echo   run.bat interpret program.bin memory.xml 0 32
echo   run.bat interpret copy.bin copy-dump.xml 0 202 --input examples\input.xml
echo.
echo To run unit tests, use test.bat.
echo.
pause
exit /b 0
