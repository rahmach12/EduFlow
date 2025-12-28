
$baseUrl = "http://localhost:8080/api"
$ErrorActionPreference = "Stop"

function Print-Msg($msg) {
    Write-Host "[$([DateTime]::Now.ToString('HH:mm:ss'))] $msg" -ForegroundColor Cyan
}

try {
    Print-Msg "🚀 Starting Super Seed V2..."

    # 1. AUTHENTICATE ADMIN (Needed for some services if securized, but Users might be open or need token)
    # Assuming /users might need token or is open. Let's get token just in case.
    $adminToken = ""
    try {
        $loginRes = Invoke-RestMethod -Method Post -Uri "$baseUrl/auth/login" -Body (@{ email = "admin@admin.com"; password = "admin123" } | ConvertTo-Json) -ContentType "application/json"
        $adminToken = $loginRes.data.token
        Print-Msg "✅ Admin Token Acquired"
    }
    catch {
        Print-Msg "⚠️ Could not login as admin (maybe not seeded yet?), proceeding without token for now..."
    }
    
    $headers = @{}
    if ($adminToken) { $headers = @{ Authorization = "Bearer $adminToken" } }

    # 2. POPULATE USERS (User Service)
    # We want to match Auth users and add some more
    $users = @(
        @{ name = "Admin User"; email = "admin@admin.com"; role = "ADMIN" },
        @{ name = "Etudiant Demo"; email = "etudiant@test.com"; role = "ETUDIANT" },
        @{ name = "Jean Dupont"; email = "jean.dupont@test.com"; role = "ETUDIANT" },
        @{ name = "Sarah Connor"; email = "sarah.connor@test.com"; role = "ETUDIANT" },
        @{ name = "John Doe"; email = "john.doe@test.com"; role = "ETUDIANT" },
        @{ name = "Alice Wonderland"; email = "alice@test.com"; role = "ETUDIANT" }
    )

    Print-Msg "👥 Seeding Users..."
    foreach ($u in $users) {
        try {
            # Check if user exists (by email) - simplistic check by just trying to create
            # Or simplified: just Create, ignore error if duplicate
            Invoke-RestMethod -Method Post -Uri "$baseUrl/users" -Body ($u | ConvertTo-Json) -ContentType "application/json" -Headers $headers
            Print-Msg "   + User Created: $($u.name)"
        }
        catch {
            # 400 or 500 likely means already exists
            Print-Msg "   . User likely exists: $($u.name)"
        }
    }

    Print-Msg "✨ User Seeding Complete!"

}
catch {
    Print-Msg "❌ Error: $($_.Exception.Message)"
}
