@echo off
setlocal enabledelayedexpansion

if not exist build mkdir build

set "COMMON_FLAGS=-O2 -Iinclude -Iinclude/SDL2 -Iprograms"
set "COMMON_LIBS=-Llib -lmingw32 -lSDL2_bgi -lSDL2main -lSDL2 -lSDL2_image -lm"

if "%~1"=="" goto :compile_all

set "TARGET=%~1"
if not exist "%TARGET%" (
    if exist "programs\%TARGET%" (
        set "TARGET=programs\%TARGET%"
    ) else (
        echo Error: file not found: %~1
        exit /b 1
    )
)

call :compile_one "%TARGET%"
exit /b %ERRORLEVEL%

:compile_all
set "FOUND=0"
for %%f in (programs\*.cpp programs\*.cc programs\*.cxx programs\*.c) do (
    if exist "%%f" (
        set "FOUND=1"
        call :compile_one "%%f" || exit /b 1
    )
)
if "!FOUND!"=="0" (
    echo No .c or .cpp files found in programs\
    exit /b 0
)
echo Done!
exit /b 0

:compile_one
set "SRC=%~1"
set "NAME=%~n1"
set "EXT=%~x1"
if /i "!EXT!"==".c" (
    echo [gcc] !SRC! -^> build\!NAME!.exe
    gcc !COMMON_FLAGS! -std=gnu99 "!SRC!" -o "build\!NAME!.exe" !COMMON_LIBS!
) else (
    echo [g++] !SRC! -^> build\!NAME!.exe
    g++ !COMMON_FLAGS! -std=c++14 -Wno-write-strings -static-libgcc -static-libstdc++ "!SRC!" -o "build\!NAME!.exe" !COMMON_LIBS!
)
exit /b %ERRORLEVEL%
