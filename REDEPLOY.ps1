# Redeploy Script for Gustocraft
# Run this script after making code changes

Write-Host "🔨 Building application..." -ForegroundColor Cyan

# Add Maven to PATH
$env:PATH += ";C:\Apache\maven\bin"

# Build WAR file
mvn clean package -q

if ($LASTEXITCODE -eq 0) {
    Write-Host "✅ Build successful!" -ForegroundColor Green
    
    # Copy to Tomcat
    Write-Host "📦 Deploying to Tomcat..." -ForegroundColor Cyan
    Copy-Item "target\gustocraft.war" "C:\Apache\tomcat\apache-tomcat-10.1.28\webapps\" -Force
    
    Write-Host "✅ Deployment complete!" -ForegroundColor Green
    Write-Host ""
    Write-Host "⏳ Wait 10 seconds for Tomcat to reload the application" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "🌐 Access: http://localhost:8080/gustocraft/views/dashboard.jsp" -ForegroundColor Cyan
} 
else {
    Write-Host "❌ Build failed! Check the errors above." -ForegroundColor Red
}

Write-Host ""
Write-Host "Press any key to close..." -ForegroundColor Gray
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
