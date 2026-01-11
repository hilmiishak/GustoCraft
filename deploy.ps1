# GustoCraft Deployment Script

# 1. CONFIGURATION
# ----------------------------------------------------------------
# Define the path to your specific Tomcat in Downloads
$TOMCAT_HOME = "C:\Users\ACER\Downloads\apache-tomcat-9.0.113-windows-x64\apache-tomcat-9.0.113"
$PROJECT_ROOT = "c:\Users\ACER\OneDrive - Universiti Sains Islam Malaysia\Desktop\GustoCraft"
$WAR_NAME = "gustocraft"
$WEBAPP_DIR = "$TOMCAT_HOME\webapps"

# 2. ENVIRONMENT OVERRIDE
# ----------------------------------------------------------------
# Force Windows to use THIS Tomcat, not the installed one
$env:CATALINA_HOME = $TOMCAT_HOME
$env:CATALINA_BASE = $TOMCAT_HOME

Write-Host "Starting Deployment..." -ForegroundColor Cyan
Write-Host "Targeting Tomcat at: $TOMCAT_HOME" -ForegroundColor Gray

# 3. BUILD
# ----------------------------------------------------------------
Write-Host "Building project with Maven..." -ForegroundColor Yellow
Set-Location "$PROJECT_ROOT"
mvn clean package

if ($LASTEXITCODE -ne 0) {
    Write-Error "Maven build failed!"
    exit 1
}

# 4. STOP TOMCAT
# ----------------------------------------------------------------
Write-Host "Stopping Tomcat..." -ForegroundColor Yellow
if (Test-Path "$TOMCAT_HOME\bin\shutdown.bat") {
    & "$TOMCAT_HOME\bin\shutdown.bat"
    Start-Sleep -Seconds 5
}

# 5. DEPLOY
# ----------------------------------------------------------------
Write-Host "Deploying WAR file..." -ForegroundColor Yellow

# Clean old files
Remove-Item "$WEBAPP_DIR\$WAR_NAME" -Recurse -Force -ErrorAction SilentlyContinue
Remove-Item "$WEBAPP_DIR\$WAR_NAME.war" -Force -ErrorAction SilentlyContinue

# Copy new file
Copy-Item "$PROJECT_ROOT\target\$WAR_NAME.war" "$WEBAPP_DIR\$WAR_NAME.war"

# 6. START TOMCAT
# ----------------------------------------------------------------
Write-Host "Starting Tomcat..." -ForegroundColor Green
& "$TOMCAT_HOME\bin\startup.bat"

Write-Host "Done! Go to: http://localhost:8080/gustocraft/views/search.jsp" -ForegroundColor Green