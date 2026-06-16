param(
    [string]$Endpoint = $env:FOUNDRY_LOCAL_ENDPOINT
)

if ([string]::IsNullOrWhiteSpace($Endpoint)) {
    Write-Host "FOUNDRY_LOCAL_ENDPOINT non impostato. Eseguire: foundry service status"
    exit 1
}

Write-Host "Verifico Foundry Local: $Endpoint"
try {
    $status = Invoke-RestMethod -Uri "$Endpoint/openai/status" -Method Get -TimeoutSec 5
    $status | ConvertTo-Json -Depth 10
}
catch {
    Write-Host "Endpoint non raggiungibile: $($_.Exception.Message)"
    exit 1
}
