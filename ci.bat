@echo off
setlocal

cmake -S . -B build
if errorlevel 1 exit /b %errorlevel%

cmake --build build --config Release
if errorlevel 1 exit /b %errorlevel%

ctest --test-dir build -C Release --output-on-failure
if errorlevel 1 exit /b %errorlevel%

if not exist dist mkdir dist
if exist build\Release\hello.exe (
  copy /Y build\Release\hello.exe dist\hello.exe
) else if exist build\hello.exe (
  copy /Y build\hello.exe dist\hello.exe
) else (
  echo hello executable not found
  exit /b 1
)
if errorlevel 1 exit /b %errorlevel%

exit /b 0
