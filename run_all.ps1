$host.ui.RawUI.WindowTitle = "EduFlow - Microservices Launcher (H2 Mode)"

Write-Host "===================================================" -ForegroundColor Cyan
Write-Host "   EduFlow Architecture Microservices Manager (H2)" -ForegroundColor Cyan
Write-Host "===================================================" -ForegroundColor Cyan

# 1. Start Discovery Service
Write-Host "1. Starting Discovery Service (Eureka)..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\discovery-service" -NoNewWindow
Start-Sleep -Seconds 15

# 2. Start Config Server
Write-Host "2. Starting Config Server..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\config-server" -NoNewWindow
Start-Sleep -Seconds 15

# 3. Start API Gateway
Write-Host "3. Starting API Gateway..." -ForegroundColor Yellow
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\api-gateway" -NoNewWindow
Start-Sleep -Seconds 10

# 4. Start Microservices
Write-Host "4. Starting Business Services..." -ForegroundColor Yellow

Write-Host "   - Auth Service (8088)..."
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\auth-service" -NoNewWindow

Write-Host "   - User Service (8091)..."
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\user-service" -NoNewWindow

Write-Host "   - Formation Service (8082)..."
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\formation-service" -NoNewWindow

Write-Host "   - Inscription Service (8083)..."
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\inscription-service" -NoNewWindow

Write-Host "   - Payment Service (8084)..."
Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory ".\payment-service" -NoNewWindow

Write-Host "===================================================" -ForegroundColor Green
Write-Host "   All Services are launching!" -ForegroundColor Green
Write-Host "   Eureka Dashboard: http://localhost:8761" -ForegroundColor Green
Write-Host "   Config Server:    http://localhost:8888" -ForegroundColor Green
Write-Host "   API Gateway:      http://localhost:8080" -ForegroundColor Green
Write-Host "===================================================" -ForegroundColor Green
