# Script para corrigir o PATH do usuário
# Execute este script no PowerShell para corrigir o caminho do Whisper

Write-Host "Corrigindo PATH do usuário..." -ForegroundColor Cyan

# Remove entradas incorretas de whisper do PATH do usuário
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (-not $userPath) {
    Write-Host "PATH do usuário está vazio." -ForegroundColor Yellow
    $userPath = ''
}

$paths = $userPath -split ';' | Where-Object { $_ -and $_ -notmatch 'whisper\.cpp' -and $_ -notmatch 'whisper\.exe' -and $_ -notmatch 'whisper-cli\.exe' }
$newUserPath = [string]::Join(';', $paths)
[Environment]::SetEnvironmentVariable('Path', $newUserPath, 'User')

Write-Host "Entradas antigas do Whisper removidas do PATH." -ForegroundColor Green

# Adiciona o caminho correto
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if (-not $userPath) {
    $userPath = ''
}

$paths = $userPath -split ';' | Where-Object { $_ }
$paths += 'H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS\tools\whisper.cpp\build\bin\Release'
$newUserPath = [string]::Join(';', $paths)
[Environment]::SetEnvironmentVariable('Path', $newUserPath, 'User')

Write-Host "Caminho correto adicionado ao PATH:" -ForegroundColor Green
Write-Host "  H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS\tools\whisper.cpp\build\bin\Release" -ForegroundColor White
Write-Host ""
Write-Host "PATH do usuário atualizado." -ForegroundColor Green
Write-Host ""
Write-Host "Para aplicar as mudanças:" -ForegroundColor Yellow
Write-Host "1. Feche todos os terminais abertos" -ForegroundColor White
Write-Host "2. Abra um novo terminal PowerShell" -ForegroundColor White
Write-Host "3. Execute: Get-Command whisper-cli.exe" -ForegroundColor White
Write-Host "   O comando deve retornar o caminho do whisper-cli.exe" -ForegroundColor White
Write-Host ""
Write-Host "Se o whisper-cli.exe for encontrado, execute o script de setup:" -ForegroundColor Yellow
Write-Host "  cd 'H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS'" -ForegroundColor White
Write-Host "  .\scripts\setup-transcription-env.ps1" -ForegroundColor White
