
$baseUrl = "http://localhost:8080/api"
$ErrorActionPreference = "Stop"

function Log-Info($msg, $color = "Cyan") {
    Write-Host "[$([DateTime]::Now.ToString('HH:mm:ss'))] $msg" -ForegroundColor $color
}

function Test-Endpoint($method, $uri, $headers = @{}, $body = $null) {
    try {
        if ($body) {
            $res = Invoke-RestMethod -Method $method -Uri $uri -Headers $headers -Body ($body | ConvertTo-Json) -ContentType "application/json"
        }
        else {
            $res = Invoke-RestMethod -Method $method -Uri $uri -Headers $headers -ContentType "application/json"
        }
        return $res
    }
    catch {
        Write-Host "   ❌ Error calling $uri : $($_.Exception.Message)" -ForegroundColor Red
        if ($_.Exception.Response) {
            # Write-Host "Response Status: $($_.Exception.Response.StatusCode)"
        }
        return $null
    }
}

Log-Info "🚀 STARTING BACKEND TEST SEQUENCE" "Yellow"

# 1. Login Admin
Log-Info "1. Testing Admin Login..."
$adminRes = Test-Endpoint "Post" "$baseUrl/auth/login" @{} @{ email = "admin@admin.com"; password = "admin123" }
if ($adminRes -and $adminRes.data.token) {
    $adminToken = $adminRes.data.token
    $adminHeaders = @{ Authorization = "Bearer $adminToken" }
    Log-Info "   ✅ Admin Login Success" "Green"
}
else {
    Log-Info "   ❌ Admin Login Failed" "Red"
    exit
}

# 2. Check Formations
Log-Info "2. Checking Formations..."
$formations = Test-Endpoint "Get" "$baseUrl/formations" $adminHeaders
if ($formations -and $formations.Count -gt 0) {
    Log-Info "   ✅ Formations found: $($formations.Count)" "Green"
    $targetFormation = $formations[0]
    Log-Info "   👉 Target Formation: $($targetFormation.titre) (ID: $($targetFormation.id))" "Gray"
}
else {
    Log-Info "   ⚠️ No formations found. Creating one..." "Yellow"
    $newF = Test-Endpoint "Post" "$baseUrl/formations" $adminHeaders @{ titre = "Test Formation"; description = "Test Desc"; duree = 10 }
    if ($newF) {
        $targetFormation = $newF.data
        Log-Info "   ✅ Formation Created: $($targetFormation.titre)" "Green"
    }
    else {
        Log-Info "   ❌ Failed to create formation" "Red"
        exit
    }
}

# 3. Login Student
Log-Info "3. Testing Student Login..."
$studentRes = Test-Endpoint "Post" "$baseUrl/auth/login" @{} @{ email = "etudiant@test.com"; password = "etudiant123" }
if ($studentRes -and $studentRes.data.token) {
    $studentToken = $studentRes.data.token
    $studentHeaders = @{ Authorization = "Bearer $studentToken" }
    Log-Info "   ✅ Student Login Success" "Green"
}
else {
    Log-Info "   ❌ Student Login Failed" "Red"
    exit
}

# 4. Inscription
Log-Info "4. Testing Inscription..."
# Check if already enrolled
$myIns = Test-Endpoint "Get" "$baseUrl/inscriptions/my" $studentHeaders
$existing = $myIns | Where-Object { $_.formationId -eq $targetFormation.id }

if ($existing) {
    Log-Info "   ⚠️ Already enrolled. ID: $($existing.id)" "Yellow"
    $inscriptionId = $existing.id
}
else {
    $insRes = Test-Endpoint "Post" "$baseUrl/inscriptions" $studentHeaders @{ formationId = $targetFormation.id }
    if ($insRes -and $insRes.data) {
        $inscriptionId = $insRes.data.id
        Log-Info "   ✅ Inscription Created. ID: $inscriptionId" "Green"
    }
    else {
        Log-Info "   ❌ Inscription Failed" "Red"
        exit
    }
}

# 5. Payment
Log-Info "5. Testing Payment..."
$payRes = Test-Endpoint "Post" "$baseUrl/payments" $studentHeaders @{ inscriptionId = $inscriptionId; montant = 150.0; modePaiement = "CARTE_BANCAIRE" }
if ($payRes -and $payRes.data) {
    Log-Info "   ✅ Payment Processed. Status: $($payRes.data.status)" "Green"
}
else {
    Log-Info "   ❌ Payment Failed" "Red"
}

Log-Info "🎉 TEST SEQUENCE COMPLETED" "Yellow"
