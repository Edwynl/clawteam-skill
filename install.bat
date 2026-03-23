@echo off
REM ClawTeam Skill Installation Script for Windows
REM Usage: install.bat

setlocal

set "SKILL_DIR=%USERPROFILE%\.clawteam\skills\clawteam"
set "SCRIPT_DIR=%~dp0"

echo Installing ClawTeam Skill to %SKILL_DIR%...

REM Create directory if it doesn't exist
if not exist "%USERPROFILE%\.clawteam\skills" mkdir "%USERPROFILE%\.clawteam\skills"

REM Remove existing installation if present
if exist "%SKILL_DIR%" (
    echo Removing existing installation...
    rmdir /s /q "%SKILL_DIR%"
)

REM Create symlink
echo Creating symlink...
mklink /D /J "%SKILL_DIR%" "%SCRIPT_DIR%" >nul 2>&1 || (
    echo Failed to create symlink, copying files instead...
    xcopy /e /i /y "%SCRIPT_DIR%*" "%SKILL_DIR%"
)

echo.
echo Installation complete!
echo.
echo Verify with:
echo   dir %USERPROFILE%\.clawteam\skills\clawteam

endlocal
