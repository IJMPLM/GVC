@echo off
setlocal enabledelayedexpansion

if not exist build mkdir build

echo Building SDL2_bgi.dll...
gcc -O2 -std=gnu99 -Wall -Isrc -Iinclude -Iinclude/SDL2 -c src/SDL2_bgi.c -o build/SDL2_bgi.o || exit /b 1
gcc -shared -o build/SDL2_bgi.dll build/SDL2_bgi.o -Llib -lSDL2 -Wl,--out-implib,lib/libSDL2_bgi.dll.a || exit /b 1

echo Building test programs...
for %%f in (test\*.c) do (
    set "name=%%~nf"
    if /i not "!name!"=="turtle" (
        set "extra="
        if /i "!name!"=="turtledemo" set "extra=test\turtle.c"
        echo   gcc !name!.exe
        gcc -O2 -std=gnu99 -Iinclude -Iinclude/SDL2 -Itest "%%f" !extra! -o "build\!name!.exe" -Llib -lmingw32 -lSDL2_bgi -lSDL2main -lSDL2 -lSDL2_image -lm || exit /b 1
    )
)

echo Done! All test programs built in build\
