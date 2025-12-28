
$baseDir = "c:\Users\MSI\Downloads\ProjetSpringBoot"
Set-Location $baseDir

Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "INITIALISATION DE LA DEMO EDUFLOW" -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# 1. Kill existing processes
Write-Host "Nettoyage des anciens processus..." -ForegroundColor Yellow
Stop-Process -Name java -Force -ErrorAction SilentlyContinue
Stop-Process -Name node -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 5

# 2. Start Backend
Write-Host "Demarrage du Backend (Microservices)..." -ForegroundColor Yellow
$services = @("discovery-service", "config-server", "api-gateway", "auth-service", "user-service", "formation-service", "inscription-service", "payment-service")

foreach ($s in $services) {
    Write-Host "   -> Demarrage de $s..."
    $servicePath = Join-Path $baseDir $s
    Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory $servicePath -NoNewWindow
    if ($s -eq "discovery-service" -or $s -eq "config-server") { Start-Sleep -Seconds 20 }
}

# 3. Start Frontend
Write-Host "Demarrage du Frontend (Angular)..." -ForegroundColor Yellow
$frontPath = Join-Path $baseDir "frontend-angular"
Start-Process -FilePath "npm" -ArgumentList "start" -WorkingDirectory $frontPath -NoNewWindow

Write-Host "TOUT EST LANCE !" -ForegroundColor Green
Write-Host "   Frontend: http://localhost:4200"
Write-Host "   API Gateway: http://localhost:8080"
Write-Host "   Eureka Dashboard: http://localhost:8761"

# 4. Seeding Data (Auto)
Write-Host "La base sera remplie automatiquement dans 60s..." -ForegroundColor Yellow
Start-Sleep -Seconds 60
powershell -File .\seed_simple.ps1
Write-Host "Base de données prête !" -ForegroundColor Green
