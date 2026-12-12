@echo off
title SafeMap - Safety-Aware Navigation System (DSATM CSE Group C3)
cd /d "%~dp0"
echo =========================================================================
echo   SAFEMAP: Safety-Aware Navigation ^& Route Risk Evaluation System
echo   DSATM Department of Computer Science ^& Engineering (BCS306 - Group C3)
echo =========================================================================
echo.
echo Launching SafeMap Desktop Application...

if exist "target\safemap-core-1.0.0-SNAPSHOT-standalone.jar" (
    java -jar "target\safemap-core-1.0.0-SNAPSHOT-standalone.jar"
) else (
    echo Building and starting via Maven JavaFX runner...
    call mvn.cmd javafx:run
)

pause
