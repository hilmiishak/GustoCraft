# Maven Installation Script for Windows
# Run this AFTER downloading Maven ZIP to Downloads folder

Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Maven Installation Helper" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan

# 1. Check for Maven ZIP in Downloads
$downloadPath = "$env:USERPROFILE\Downloads"
$mavenZip = Get-ChildItem -Path $downloadPath -Filter "apache-maven-*-bin.zip" | Select-Object -First 1

if ($mavenZip) {
    Write-Host "`n✓ Found Maven ZIP: $($mavenZip.Name)" -ForegroundColor Green
    
    # 2. Create Apache directory if not exists
    $apacheDir = "C:\Apache"
    if (!(Test-Path $apacheDir)) {
        New-Item -ItemType Directory -Path $apacheDir
        Write-Host "✓ Created directory: $apacheDir" -ForegroundColor Green
    }
    
    # 3. Extract Maven
    Write-Host "`nExtracting Maven..." -ForegroundColor Yellow
    Expand-Archive -Path $mavenZip.FullName -DestinationPath $apacheDir -Force
    
    # 4. Rename to simple 'maven' folder
    $extractedFolder = Get-ChildItem -Path $apacheDir -Filter "apache-maven-*" | Select-Object -First 1
    $targetPath = "C:\Apache\maven"
    
    if (Test-Path $targetPath) {
        Remove-Item -Recurse -Force $targetPath
    }
    
    Rename-Item -Path $extractedFolder.FullName -NewName "maven"
    Write-Host "✓ Maven extracted to: C:\Apache\maven" -ForegroundColor Green
    
    # 5. Add to PATH (User environment variable)
    Write-Host "`nAdding Maven to PATH..." -ForegroundColor Yellow
    $currentPath = [Environment]::GetEnvironmentVariable("Path", "User")
    $mavenBin = "C:\Apache\maven\bin"
    
    if ($currentPath -notlike "*$mavenBin*") {
        [Environment]::SetEnvironmentVariable("Path", "$currentPath;$mavenBin", "User")
        $env:Path += ";$mavenBin"
        Write-Host "✓ Maven added to PATH" -ForegroundColor Green
    } else {
        Write-Host "✓ Maven already in PATH" -ForegroundColor Green
    }
    
    # 6. Set MAVEN_HOME
    [Environment]::SetEnvironmentVariable("MAVEN_HOME", "C:\Apache\maven", "User")
    $env:MAVEN_HOME = "C:\Apache\maven"
    Write-Host "✓ MAVEN_HOME set to: C:\Apache\maven" -ForegroundColor Green
    
    # 7. Verify installation
    Write-Host "`n========================================" -ForegroundColor Cyan
    Write-Host "  Verifying Installation" -ForegroundColor Cyan
    Write-Host "========================================" -ForegroundColor Cyan
    
    # Refresh PATH for current session
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
    
    Start-Sleep -Seconds 2
    
    & "C:\Apache\maven\bin\mvn.cmd" -version
    
    Write-Host "`n========================================" -ForegroundColor Green
    Write-Host "  Maven Installation Complete! ✓" -ForegroundColor Green
    Write-Host "========================================" -ForegroundColor Green
    Write-Host "`nNext steps:" -ForegroundColor Yellow
    Write-Host "1. Close and reopen PowerShell (to load new PATH)" -ForegroundColor White
    Write-Host "2. Run: mvn -version" -ForegroundColor White
    Write-Host "3. Continue with: mvn clean package" -ForegroundColor White
    
} else {
    Write-Host "`n✗ Maven ZIP not found in Downloads folder" -ForegroundColor Red
    Write-Host "`nPlease:" -ForegroundColor Yellow
    Write-Host "1. Download Maven from: https://maven.apache.org/download.cgi" -ForegroundColor White
    Write-Host "2. Look for 'Binary zip archive' (apache-maven-3.9.x-bin.zip)" -ForegroundColor White
    Write-Host "3. Save to Downloads folder" -ForegroundColor White
    Write-Host "4. Run this script again" -ForegroundColor White
}
