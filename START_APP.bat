@echo off
echo ========================================
echo   Starting Gustocraft Application
echo ========================================
echo.

echo [INFO] Starting Tomcat...
cd /d "C:\Apache\tomcat\apache-tomcat-10.1.28\bin"
call startup.bat

echo.
echo [INFO] Waiting for Tomcat to start (15 seconds)...
timeout /t 15 /nobreak >NUL

echo.
echo [SUCCESS] Opening browser...
start http://localhost:8080/gustocraft/views/login.jsp

echo.
echo ========================================
echo   Gustocraft is now running
echo ========================================
echo.
echo Login credentials:
echo   Username: john_cook
echo   Password: password123
echo.
echo To stop: Double-click STOP_APP.bat
echo.
pause
echo.
echo ========================================
echo   Gustocraft is now running
echo ========================================
echo.
echo Login credentials:
echo   Username: john_cook
echo   Password: password123
echo.
echo To stop Tomcat, run: C:\Apache\tomcat\apache-tomcat-10.1.28\bin\shutdown.bat
echo.
pause
