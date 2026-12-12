@echo off
setlocal
cd /d "%~dp0"

where py >nul 2>nul
if %errorlevel%==0 (
    py -3 -m unittest discover -s tests -v
) else (
    python -m unittest discover -s tests -v
)
set "test_result=%errorlevel%"

echo.
if %test_result%==0 (
    echo All tests passed.
) else (
    echo Tests failed. Exit code: %test_result%
)
pause
exit /b %test_result%
