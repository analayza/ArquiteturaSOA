Write-Host "Configurando datasource Prometheus..."

$headers = @{
    'Content-Type' = 'application/json'
    'Accept'       = 'application/json'
}

$auth = "admin:admin"
$bytes = [System.Text.Encoding]::UTF8.GetBytes($auth)
$base64 = [Convert]::ToBase64String($bytes)
$headers.Authorization = "Basic $base64"

$datasource = @{
    name      = 'Prometheus'
    type      = 'prometheus'
    access    = 'proxy'
    url       = 'http://prometheus:9090'
    isDefault = $true
    jsonData  = @{
        timeInterval = '15s'
        queryTimeout = '60s'
    }
}

try {
    Invoke-RestMethod -Uri "http://localhost:3000/api/datasources" `
        -Method Post -Headers $headers -Body ($datasource | ConvertTo-Json -Depth 10)

    Write-Host "Datasource criado!" -ForegroundColor Green
}
catch {
    Write-Host "Falha ao criar datasource: $($_.Exception.Message)" -ForegroundColor Red
}

Write-Host "`nImportando dashboard..."

$dashboardJson = Get-Content "grafana/provisioning/dashboards/soa-dashboard.json" -Raw

try {
    Invoke-RestMethod -Uri "http://localhost:3000/api/dashboards/db" `
        -Method Post -Headers $headers -Body $dashboardJson

    Write-Host "Dashboard importado!" -ForegroundColor Green
}
catch {
    Write-Host "Erro ao importar dashboard: $($_.Exception.Message)" -ForegroundColor Red
}