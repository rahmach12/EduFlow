$projects = @("discovery-service", "config-server", "api-gateway", "auth-service", "user-service", "formation-service", "inscription-service", "payment-service")

foreach ($project in $projects) {
    Write-Host "Building $project..." -ForegroundColor Cyan
    Set-Location ".\$project"
    mvn clean compile
    if ($LASTEXITCODE -ne 0) {
        Write-Host "Build failed for $project!" -ForegroundColor Red
        exit 1
    }
    Set-Location ".."
}

Write-Host "All projects built successfully!" -ForegroundColor Green
