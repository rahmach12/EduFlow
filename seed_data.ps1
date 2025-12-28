# ==========================================
# 🚀 EduFlow - Script de Remplissage de Données
# ==========================================

$baseUrl = "http://localhost:8080"
$ErrorActionPreference = "Stop"

function Print-Msg($msg, $color = "Cyan") {
    Write-Host "[$([DateTime]::Now.ToString('HH:mm:ss'))] $msg" -ForegroundColor $color
}

try {
    # 1. Authentification ADMIN
    Print-Msg "🔑 Connexion Admin..." "Yellow"
    $adminBody = @{ email = "admin@admin.com"; password = "admin123" } | ConvertTo-Json
    $adminLogin = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth-service/auth/login" -Body $adminBody -ContentType "application/json"
    $adminToken = $adminLogin.data.token
    $adminHeaders = @{ Authorization = "Bearer $adminToken" }
    Print-Msg "✅ Admin connecté!" "Green"

    # 2. Authentification ETUDIANT
    Print-Msg "🔑 Connexion Étudiant..." "Yellow"
    try {
        $studentReg = @{ email = "etudiant@test.com"; password = "etudiant123"; name = "Alex Etudiant"; role = "ROLE_USER" } | ConvertTo-Json
        Invoke-RestMethod -Method Post -Uri "$baseUrl/auth-service/auth/register" -Body $studentReg -ContentType "application/json" -ErrorAction SilentlyContinue | Out-Null
    }
    catch { }

    $studentBody = @{ email = "etudiant@test.com"; password = "etudiant123" } | ConvertTo-Json
    $studentLogin = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth-service/auth/login" -Body $studentBody -ContentType "application/json"
    $studentToken = $studentLogin.data.token
    $studentHeaders = @{ Authorization = "Bearer $studentToken" }
    Print-Msg "✅ Étudiant connecté!" "Green"

    # 3. Création des FORMATIONS
    Print-Msg "📚 Création des formations..." "Yellow"
    $formations = @(
        @{ titre = "Angular Masterclass"; description = "Devenez expert Angular 16+ avec RxJS et standalones components"; duree = 35 },
        @{ titre = "Spring Boot Microservices"; description = "Architecture Distribuée, Eureka, Gateway, Config Server"; duree = 45 },
        @{ titre = "DevOps CI/CD"; description = "Docker, Kubernetes, Jenkins et GitHub Actions"; duree = 25 }
    )

    $formationIds = @()
    foreach ($f in $formations) {
        try {
            $json = $f | ConvertTo-Json
            $res = Invoke-RestMethod -Method Post -Uri "$baseUrl/formation-service/formations" -Headers $adminHeaders -Body $json -ContentType "application/json"
            $formationIds += $res.id
            Print-Msg "   + Formation créée: $($f.titre)" "Gray"
        }
        catch {
            Print-Msg "   ! Erreur création formation: $($f.titre)" "Red"
        }
    }

    $allFormations = Invoke-RestMethod -Method Get -Uri "$baseUrl/formation-service/formations" -Headers $adminHeaders
    $formationIds = $allFormations | Select-Object -ExpandProperty id

    # 4. Inscription de l'étudiant
    if ($formationIds.Count -gt 0) {
        Print-Msg "📝 Inscription de l'étudiant..." "Yellow"
        $targetFormationId = $formationIds[0]
        $inscriptionBody = @{ formationId = $targetFormationId } | ConvertTo-Json
        try {
            $insRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/inscription-service/inscriptions" -Headers $studentHeaders -Body $inscriptionBody -ContentType "application/json"
            Print-Msg "   ✅ Inscrit à la formation ID: $targetFormationId" "Green"
            
            if ($insRes.id) {
                Print-Msg "💳 Paiement de l'inscription..." "Yellow"
                $paymentBody = @{ 
                    inscriptionId = $insRes.id
                    montant       = 299.99
                    methode       = "CARTE_BANCAIRE"
                } | ConvertTo-Json
                try {
                    Invoke-RestMethod -Method Post -Uri "$baseUrl/payment-service/payments" -Headers $studentHeaders -Body $paymentBody -ContentType "application/json"
                    Print-Msg "   ✅ Paiement effectué avec succès!" "Green"
                }
                catch {
                    Print-Msg "   ❌ Erreur Paiement: $_" "Red"
                }
            }
        }
        catch {
            Print-Msg "   ! Déjà inscrit ou erreur inscription" "Red"
        }
    }

    Print-Msg "🎉 TOUT EST TERMINÉ ! La base de données est remplie." "Cyan"
    Print-Msg "👉 Connectez-vous avec: admin@admin.com / admin123" "Cyan"

}
catch {
    Print-Msg "❌ ERREUR CRITIQUE: $($_.Exception.Message)" "Red"
    Print-Msg "Vérifiez que tous les services sont bien démarrés." "Red"
}
