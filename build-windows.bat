@echo off
chcp 65001 >nul
setlocal

echo ========================================================
echo   بناء برنامج تقييم وتكوين بريد الجزائر (Windows 64-bit)
echo ========================================================
echo.

where node >nul 2>nul
if errorlevel 1 (
  echo [خطأ] لم يتم العثور على Node.js على هذا الجهاز.
  echo ثبّت Node.js LTS من: https://nodejs.org
  pause
  exit /b 1
)

echo [1/4] تثبيت الحزم الأساسية...
call npm install
if errorlevel 1 goto :error

echo [2/4] تثبيت أدوات بناء Windows (Electron)...
call npm install --no-save electron electron-builder
if errorlevel 1 goto :error

echo [3/4] بناء ملفات التطبيق...
call npm run build
if errorlevel 1 goto :error

echo [4/4] إنشاء ملف التثبيت (.exe - 64-bit)...
call npx electron-builder --win nsis portable --x64
if errorlevel 1 goto :error

echo.
echo ========================================================
echo   تم البناء بنجاح! ملفات البرنامج داخل مجلد release
echo ========================================================
explorer release
pause
exit /b 0

:error
echo.
echo [خطأ] تعذّر إكمال البناء. تحقق من الاتصال بالإنترنت وأعد المحاولة.
pause
exit /b 1
