@echo off

where cl.exe >nul 2>&1

if NOT %errorlevel% == 0 (
    call "D:\Apps\Microsoft Visual Studio\18\Community\Common7\Tools\VsDevCmd.bat" -arch=x64 -host_arch=x64
    echo MSVC Toolchain activated.
)
