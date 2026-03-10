@echo off
echo Script loaded.
echo You are free to close this script now

set "Script=%~dp0MAIN.ahk"
set "AHKV2=%~dp0AutoHotkey_2.0.19"
set "AHK32=%AHKV2%\AutoHotkey32.exe"
set "AHK64=%AHKV2%\AutoHotkey64.exe"

if defined ProgramFiles(x86) (
    set "AHK=%AHK64%"
) else (
    set "AHK=%AHK32%"
)

call "%AHK%" "%Script%"


