# Script PowerShell pour créer des utilisateurs de test

Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Création des comptes utilisateurs" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# Configuration
$apiUrl = "http://localhost:8080/auth-service/auth/register"

# Compte Admin
Write-Host "1. Création du compte Admin..." -ForegroundColor Yellow
$adminData = @{
    email    = "admin@admin.com"
    password = "admin123"
    name     = "Administrateur"
    role     = "ROLE_ADMIN"
}

try {
    $adminJson = $adminData | ConvertTo-Json
    $responseAdmin = Invoke-RestMethod -Uri $apiUrl -Method POST -Body $adminJson -ContentType "application/json" -TimeoutSec 10
    Write-Host "   ✓ Compte Admin créé avec succès!" -ForegroundColor Green
    Write-Host "   Email: admin@admin.com" -ForegroundColor Green
    Write-Host "   Password: admin123" -ForegroundColor Green
}
catch {
    Write-Host "   ✗ Erreur: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "   Le compte existe peut-être déjà." -ForegroundColor Yellow
}

Write-Host ""

# Compte Étudiant
Write-Host "2. Création du compte Étudiant..." -ForegroundColor Yellow
$studentData = @{
    email    = "etudiant@test.com"
    password = "etudiant123"
    name     = "Étudiant Test"
    role     = "ROLE_USER"
}

try {
    $studentJson = $studentData | ConvertTo-Json
    $responseStudent = Invoke-RestMethod -Uri $apiUrl -Method POST -Body $studentJson -ContentType "application/json" -TimeoutSec 10
    Write-Host "   ✓ Compte Étudiant créé avec succès!" -ForegroundColor Green
    Write-Host "   Email: etudiant@test.com" -ForegroundColor Green
    Write-Host "   Password: etudiant123" -ForegroundColor Green
}
catch {
    Write-Host "   ✗ Erreur: $($_.Exception.Message)" -ForegroundColor Red
    Write-Host "   Le compte existe peut-être déjà." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host " Comptes disponibles:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "ADMIN:" -ForegroundColor Magenta
Write-Host "  Email   : admin@admin.com" -ForegroundColor White
Write-Host "  Password: admin123" -ForegroundColor White
Write-Host ""
Write-Host "ÉTUDIANT:" -ForegroundColor Magenta
Write-Host "  Email   : etudiant@test.com" -ForegroundColor White
Write-Host "  Password: etudiant123" -ForegroundColor White
Write-Host ""
Write-Host "Connectez-vous sur: http://localhost:4200" -ForegroundColor Cyan
Write-Host ""
