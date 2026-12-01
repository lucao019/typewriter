$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
$projectRoot = Get-Item $projectRoot | Select-Object -ExpandProperty FullName

Write-Host "=== Nexa Transcrição - Build e Package ===" -ForegroundColor Cyan
Write-Host "Diretório: $projectRoot" -ForegroundColor Cyan
Write-Host ""

# Encontrar npm
$npmPath = $null
$nodePaths = @(
    "C:\Program Files\nodejs\npm.cmd",
    "C:\Program Files\nodejs\npm.exe",
    "$env:ProgramFiles\nodejs\npm.cmd",
    "$env:ProgramFiles\nodejs\npm.exe"
)

foreach ($path in $nodePaths) {
    if (Test-Path $path) {
        $npmPath = $path
        break
    }
}

if (-not $npmPath) {
    Write-Host "ERRO: npm não foi encontrado em caminhos comuns." -ForegroundColor Red
    Write-Host "Tente executar manualmente:" -ForegroundColor Yellow
    Write-Host "  npm run build" -ForegroundColor Yellow
    Write-Host "  npm run package" -ForegroundColor Yellow
    exit 1
}

Write-Host "npm encontrado em: $npmPath" -ForegroundColor Green
Write-Host ""

# Build
Write-Host "Iniciando build..." -ForegroundColor Cyan
Set-Location $projectRoot
& $npmPath run build
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO: Build falhou" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "Build concluído com sucesso!" -ForegroundColor Green
Write-Host ""

# Package
Write-Host "Iniciando packaging..." -ForegroundColor Cyan
& $npmPath run package
if ($LASTEXITCODE -ne 0) {
    Write-Host "ERRO: Package falhou" -ForegroundColor Red
    exit 1
}

Write-Host ""
Write-Host "=== Sucesso! ===" -ForegroundColor Green
Write-Host "Instalador disponível em: release\Nexa Transcrição Setup 0.1.0.exe" -ForegroundColor Green
Write-Host ""
