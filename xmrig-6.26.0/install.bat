batch
@echo off
echo Installing Miner to Startup Folder...

:: Define the Startup folder path
set "startUpFolder=%APPDATA%\Microsoft\Windows\Start Menu\Programs\Startup"

:: Define the current folder where this script is located
set "currentDir=%~dp0"

:: Copy the Miner executable from current folder to Startup folder
if exist "%currentDir%*.exe" (
    echo Copying Miner .exe...
    copy "%currentDir%*.exe" "%startUpFolder%\"
) else (
    echo Error: Miner .exe file not found in this folder.
)

:: Copy the Batch script to Startup folder
if exist "%currentDir%run-miner.bat" (
    echo Copying Start Script...
    copy "%currentDir%run-miner.bat" "%startUpFolder%\"
) else (
    echo Error: run-miner.bat not found in this folder.
)

echo.
echo Installation Complete!
pause