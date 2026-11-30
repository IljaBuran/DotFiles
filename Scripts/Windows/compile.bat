@echo off
setlocal

if "%~1"=="" (
    echo Usage: %~nx0 file.cpp
    exit /b 1
)

call actcl

set "name=%~n1"
set "outputFolder=%~dp1Build\"
set "version=/std:c++latest"
set "warningLevel=/W4"
set "optimizationLevel=/O2"
set "flags=/EHsc /Zi /nologo"

if not exist "%outputFolder%" mkdir "%outputFolder%"

set "output=/Fe"%outputFolder%%name%.exe" /Fd"%outputFolder%%name%.pdb" /Fo"%outputFolder%%name%.obj""

echo %output%

cl %version% %warningLevel% %optimizationLevel% %flags% %output% "%~1"
exit /b %errorlevel%
