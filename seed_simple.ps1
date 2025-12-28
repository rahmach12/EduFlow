
$baseUrl = "http://localhost:8080/api"
$ErrorActionPreference = "Stop"

function Log-Info($msg) {
    Write-Output "[$([DateTime]::Now.ToString('HH:mm:ss'))] $msg"
}

try {
    # 1. Register Admin (if not exists)
    Log-Info "Ensuring Admin exists..."
    try {
        $adminReg = @{ email = "admin@admin.com"; password = "admin123"; name = "Administrator"; role = "ROLE_ADMIN" } | ConvertTo-Json
        Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/register" -Body $adminReg -ContentType "application/json" -ErrorAction SilentlyContinue | Out-Null
        Log-Info "Admin registration attempt finished."
    }
    catch { }

    # 2. Login Admin
    Log-Info "Connecting Admin..."
    $adminBody = @{ email = "admin@admin.com"; password = "admin123" } | ConvertTo-Json
    $adminLogin = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $adminBody -ContentType "application/json"
    $adminToken = $adminLogin.data.token
    $adminHeaders = @{ Authorization = "Bearer $adminToken" }
    Log-Info "Admin connected."

    # 3. Create Formations
    Log-Info "Syncing Formations..."
    $formations = @(
        @{ titre = "Angular 19 Mastery"; description = "Expertise front-end moderne"; duree = 35 },
        @{ titre = "Spring Boot Microservices"; description = "Architecture distribuee avancee"; duree = 45 }
    )

    $formationIds = @()
    foreach ($f in $formations) {
        try {
            $json = $f | ConvertTo-Json
            $res = Invoke-RestMethod -Method Post -Uri "$baseUrl/formations" -Headers $adminHeaders -Body $json -ContentType "application/json"
            $formationIds += $res.data.id
            Log-Info "Created formation: $($f.titre)"
        }
        catch {
            Log-Info "Formation $($f.titre) might already exist."
        }
    }

    # 4. Ensure Student exists
    Log-Info "Ensuring Student exists..."
    try {
        $studentReg = @{ email = "etudiant@test.com"; password = "etudiant123"; name = "Alex Etudiant"; role = "ROLE_USER" } | ConvertTo-Json
        Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/register" -Body $studentReg -ContentType "application/json" -ErrorAction SilentlyContinue | Out-Null
    }
    catch { }

    # 5. Login Student
    $studentBody = @{ email = "etudiant@test.com"; password = "etudiant123" } | ConvertTo-Json
    $studentLogin = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body $studentBody -ContentType "application/json"
    $studentToken = $studentLogin.data.token
    $studentHeaders = @{ Authorization = "Bearer $studentToken" }
    Log-Info "Student connected."

    Log-Info "Seed completed successfully."

}
catch {
    Log-Info "ERROR during seed: $($_.Exception.Message)"
}
