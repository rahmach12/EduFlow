
$baseUrl = "http://localhost:8080/api"
$ErrorActionPreference = "Stop"

function Print-Msg($msg) {
    Write-Host "[$([DateTime]::Now.ToString('HH:mm:ss'))] $msg"
}

try {
    # 1. ADMIN LOGIN
    Print-Msg "Connexion Admin..."
    try {
        $adminCreds = @{ email = "admin@admin.com"; password = "admin123" } | ConvertTo-Json
        $loginRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $adminCreds -ContentType "application/json"
        
        if ($loginRes.data.token) {
            $token = $loginRes.data.token
            $headers = @{ Authorization = "Bearer $token" }
            Print-Msg "Admin connecte!"
        }
        else {
            throw "Pas de token recu."
        }
    }
    catch {
        Print-Msg "Admin non trouve, creation..."
        $regBody = @{ name = "Admin"; email = "admin@admin.com"; password = "admin123"; role = "ROLE_ADMIN" } | ConvertTo-Json
        Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/register" -Body $regBody -ContentType "application/json"
        
        # Retry Login
        $loginRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $adminCreds -ContentType "application/json"
        $token = $loginRes.data.token
        $headers = @{ Authorization = "Bearer $token" }
        Print-Msg "Admin cree et connecte!"
    }

    # 2. CREATE FORMATIONS
    Print-Msg "Creation des Formations..."
    $formations = @(
        @{ titre = "Java Spring Boot Expert"; description = "Devenez un pro du backend avec Spring et Microservices"; duree = 40 },
        @{ titre = "Angular & UX Design"; description = "Creez des interfaces modernes et reactives"; duree = 30 },
        @{ titre = "DevOps & CI/CD Pipelines"; description = "Maitrisez Docker, Kubernetes et Jenkins"; duree = 25 },
        @{ titre = "Python Data Science"; description = "Analyse de donnees et Machine Learning"; duree = 50 }
    )

    $formationIds = @()

    foreach ($f in $formations) {
        try {
            $body = $f | ConvertTo-Json
            $res = Invoke-RestMethod -Method Post -Uri "$baseUrl/formations" -Headers $headers -Body $body -ContentType "application/json"
            $formationIds += $res.data.id
            Print-Msg "   + Formation creee : $($f.titre)"
        }
        catch {
            Print-Msg "   ! Erreur creation $($f.titre) : $($_.Exception.Message)"
        }
    }

    # 3. STUDENT & ENROLLMENT
    Print-Msg "Gestion Etudiant..."
    
    # Register/Login Student
    $studentEmail = "etudiant@test.com"
    $studentPass = "etudiant123"
    $studentToken = ""
    
    try {
        $sReq = @{ email = $studentEmail; password = $studentPass } | ConvertTo-Json
        $sRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $sReq -ContentType "application/json"
        $studentToken = $sRes.data.token
    }
    catch {
        Print-Msg "   Creation compte etudiant..."
        $sReg = @{ name = "Alex Poole"; email = $studentEmail; password = $studentPass; role = "ROLE_USER" } | ConvertTo-Json
        Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/register" -Body $sReg -ContentType "application/json"
        
        $sRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $sReq -ContentType "application/json"
        $studentToken = $sRes.data.token
    }
    
    $studentHeaders = @{ Authorization = "Bearer $studentToken" }

    # Enroll in first 2 formations
    if ($formationIds.Count -ge 2) {
        $f1 = $formationIds[0]
        $f2 = $formationIds[1]
        
        Print-Msg "Inscriptions..."
        try {
            Invoke-RestMethod -Method Post -Uri "$baseUrl/inscriptions" -Headers $studentHeaders -Body (@{ formationId = $f1 } | ConvertTo-Json) -ContentType "application/json"
            Print-Msg "   + Inscrit a la formation ID $f1"
        }
        catch {}

        try {
            $ins2 = Invoke-RestMethod -Method Post -Uri "$baseUrl/inscriptions" -Headers $studentHeaders -Body (@{ formationId = $f2 } | ConvertTo-Json) -ContentType "application/json"
            Print-Msg "   + Inscrit a la formation ID $f2"
            
            # Pay for second one
            if ($ins2.data.id) {
                $payBody = @{ inscriptionId = $ins2.data.id; montant = 300; modePaiement = "PAYPAL" } | ConvertTo-Json
                Invoke-RestMethod -Method Post -Uri "$baseUrl/payments" -Headers $studentHeaders -Body $payBody -ContentType "application/json"
                Print-Msg "   + Paiement effectue pour inscription $($ins2.data.id)"
            }
        }
        catch {}
    }

    Print-Msg "POPULATION TERMINEE AVEC SUCCES"
    Print-Msg "Les tables contiennent maintenant des donnees."

}
catch {
    Print-Msg "ERREUR CRITIQUE : $($_.Exception.Message)"
    Print-Msg "Veuillez verifier que le Backend tourne sur localhost:8080"
}
