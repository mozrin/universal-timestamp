
$ErrorActionPreference = "Stop"

Import-Module (Join-Path $PSScriptRoot 'universal_timestamp.ps1') -Force

Write-Host "Running PowerShell wrapper tests..." -ForegroundColor Cyan

# Test 1: Get-UtNow
Write-Host "Testing Get-UtNow..." -NoNewline
$Now = Get-UtNow
if ([string]::IsNullOrWhiteSpace($Now) -or $LASTEXITCODE -ne 0) {
    Write-Error "Get-UtNow returned empty."
}
Write-Host "PASS ($Now)" -ForegroundColor Green

$NowNanos = Get-UtNowNanos
if ($LASTEXITCODE -ne 0 -or [long]$NowNanos -le 0) {
    throw "Get-UtNowNanos did not return a positive Unix timestamp."
}

# Test 2: Round trips through the directly imported script
$Cases = @(
    @{ Text = '2024-12-14T12:00:00Z'; Nanos = '1734177600000000000' }
    @{ Text = '1677-09-21T00:12:43.145224192Z'; Nanos = '-9223372036854775808' }
    @{ Text = '2262-04-11T23:47:16.854775807Z'; Nanos = '9223372036854775807' }
)
foreach ($Case in $Cases) {
    $Nanos = ConvertFrom-UtIsoString -IsoString $Case.Text
    if ($LASTEXITCODE -ne 0 -or $Nanos -cne $Case.Nanos) {
        throw "Unexpected nanoseconds for $($Case.Text): $Nanos"
    }
    $OutputStr = ConvertTo-UtIsoString -Nanos $Nanos
    if ($LASTEXITCODE -ne 0 -or $OutputStr -cne $Case.Text) {
        throw "Round trip failed. Expected $($Case.Text), got $OutputStr"
    }
    Write-Host "PASS ($OutputStr)" -ForegroundColor Green
}

Write-Host "All PowerShell tests passed!" -ForegroundColor Green
