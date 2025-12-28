
$baseDir = "c:\Users\MSI\Downloads\ProjetSpringBoot"
$services = @(
    "discovery-service",
    "config-server",
    "api-gateway",
    "auth-service",
    "user-service",
    "formation-service",
    "inscription-service",
    "payment-service"
)

Write-Output "Killing all java processes..."
Stop-Process -Name java -Force -ErrorAction SilentlyContinue
Start-Sleep -Seconds 5

function Start-Service {
    param($name)
    Write-Output "Starting $name..."
    $path = Join-Path $baseDir $name
    Start-Process -FilePath "mvn" -ArgumentList "spring-boot:run" -WorkingDirectory $path -NoNewWindow
}

Start-Service "discovery-service"
Write-Output "Waiting for Discovery Service..."
Start-Sleep -Seconds 20

Start-Service "config-server"
Write-Output "Waiting for Config Server..."
Start-Sleep -Seconds 20

foreach ($s in $services) {
    if ($s -notin @("discovery-service", "config-server")) {
        Start-Service $s
    }
}

Write-Output "All services are starting. Please wait 1-2 minutes for them to register."
