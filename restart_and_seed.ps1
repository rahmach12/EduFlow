$ErrorActionPreference = "SilentlyContinue"

Write-Host "🚀 Démarrage de l'infrastructure EduFlow..." -ForegroundColor Cyan

# 1. Discovery Service
Write-Host "Starting Discovery Service..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "discovery-service" -NoNewWindow
Start-Sleep -Seconds 15

# 2. Config Server
Write-Host "Starting Config Server..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "config-server" -NoNewWindow
Start-Sleep -Seconds 15

# 3. API Gateway
Write-Host "Starting API Gateway..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "api-gateway" -NoNewWindow
Start-Sleep -Seconds 10

# 4. Auth & User Services
Write-Host "Starting Auth & User Services..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "auth-service" -NoNewWindow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "user-service" -NoNewWindow
Start-Sleep -Seconds 10

# 5. Business Services
Write-Host "Starting Core Business Services..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "formation-service" -NoNewWindow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "inscription-service" -NoNewWindow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory "payment-service" -NoNewWindow

Write-Host "✅ Tous les services sont lancés en arrière-plan!" -ForegroundColor Green
Write-Host "⏳ Attente de 60s pour la stabilisation avant le data seeding..." -ForegroundColor Cyan
Start-Sleep -Seconds 60

# 6. Run Seed Script
Write-Host "🌱 Population de la base de données..." -ForegroundColor Magenta
./seed_data.ps1
