$projects = @("discovery-service", "api-gateway", "auth-service", "user-service", "formation-service", "inscription-service")

Write-Host "🚧 Starting Full Rebuild (Clean Install)..." -ForegroundColor Cyan

foreach ($proj in $projects) {
    Write-Host "building $proj..." -ForegroundColor Yellow
    Push-Location $proj
    cmd /c "mvn clean install -DskipTests"
    if ($LASTEXITCODE -ne 0) {
        Write-Host "❌ Build Failed for $proj" -ForegroundColor Red
        Pop-Location
        exit 1
    }
    Pop-Location
    Write-Host "✅ $proj Built Successfully" -ForegroundColor Green
}

Write-Host "🎉 All Projects Rebuilt Successfully!" -ForegroundColor Green
