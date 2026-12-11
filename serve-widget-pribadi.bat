@echo off
REM ================================================================
REM  Widget Pribadi - 1 akun, 1 inbox
REM  Server lokal khusus folder ini (port 8900, tidak bentrok 8899)
REM ================================================================
cd /d "%~dp0"

echo.
echo   Widget Pribadi - http://localhost:8900/index.html
echo   Folder : %CD%
echo   License: diisi di halaman (tidak disimpan di file ini)
echo.
echo   Biarkan jendela ini terbuka. CTRL+C untuk berhenti.
echo.

where python >nul 2>nul
if %errorlevel%==0 (
  start "" "http://localhost:8900/index.html"
  python -m http.server 8900 --bind 127.0.0.1
) else (
  where py >nul 2>nul
  if %errorlevel%==0 (
    start "" "http://localhost:8900/index.html"
    py -m http.server 8900 --bind 127.0.0.1
  ) else (
    echo [ERROR] Python tidak ditemukan di PATH.
    pause
  )
)
