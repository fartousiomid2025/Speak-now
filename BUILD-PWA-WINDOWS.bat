@echo off
chcp 65001 >nul
setlocal
cd /d "%~dp0"

echo ==========================================
echo   Speak Now 1 - PWA Build
echo ==========================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo Node.js پيدا نشد. ابتدا Node.js LTS را نصب کن:
  echo https://nodejs.org/
  pause
  exit /b 1
)

echo [1/3] Installing dependencies...
call npm install --legacy-peer-deps
if errorlevel 1 (
  echo.
  echo نصب وابستگي‌ها ناموفق بود. اتصال اينترنت و خطاهاي بالا را بررسي کن.
  pause
  exit /b 1
)

echo.
echo [2/3] Building production files...
call npm run build
if errorlevel 1 (
  echo.
  echo Build ناموفق بود. متن خطا را براي پشتيباني ارسال کن.
  pause
  exit /b 1
)

echo.
echo [3/3] Build completed.
echo Output folder: dist
echo.
echo To test locally, run:
echo   npm run preview
echo Then open the local address shown in the terminal.
echo.
pause
