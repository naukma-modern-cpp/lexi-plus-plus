@echo off
rem ===== Lexi++: зібрати й запустити все з g++ (MSYS2) у звичайному cmd =====
rem Запуск: подвійне клацання по файлу. Весь вивід потрапляє в result.txt
rem у цій теці, і файл одразу відкривається в Блокноті.
rem Потрібно: g++ з MSYS2 (UCRT64) у PATH. Рефлексія (файли 5_*) — GCC 16.1+.
chcp 65001 >nul
cd /d "%~dp0"
if not "%~1"=="inner" (
    echo Збирання... результат буде в result.txt
    call "%~f0" inner > result.txt 2>&1
    start "" notepad result.txt
    goto :eof
)
g++ --version | findstr /b "g++"

echo.
echo ########## lexi ##########
cd lexi
for %%F in (1_virtual 2_static 3_variant 4_erasure_di) do call :run %%F "-std=c++23"
call :run 5_reflection "-std=c++26 -freflection"
cd ..

echo.
echo ########## collections ##########
cd collections
for %%F in (1_virtual_collection 2_tuple_lambdas 3_variant_lambdas 4_di_reports) do call :run %%F "-std=c++23"
call :run 5_reflection_reports "-std=c++26 -freflection"
cd ..

echo.
echo Готово.
goto :eof

:run
echo.
echo === %1.cpp ===
g++ %~2 -Wall %1.cpp -o %1.exe && %1.exe
if errorlevel 1 echo --- %1.cpp: ПОМИЛКА збирання або запуску
del %1.exe 2>nul
goto :eof
