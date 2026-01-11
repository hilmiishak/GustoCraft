@echo off
echo ========================================
echo   Stopping Gustocraft Application
echo ========================================
echo.
echo [INFO] Shutting down Tomcat...
call "C:\Apache\tomcat\apache-tomcat-10.1.28\bin\shutdown.bat"
echo.
echo [SUCCESS] Tomcat stopped
echo.
pause
