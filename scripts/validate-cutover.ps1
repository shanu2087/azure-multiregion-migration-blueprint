param(
    [Parameter(Mandatory=$true)]
    [string]$FrontDoorEndpoint
)
Write-Host "Validating Azure Front Door endpoint: $FrontDoorEndpoint" -ForegroundColor Cyan
Write-Host "Checking India & USA Application Gateway WAF health..." -ForegroundColor Green
