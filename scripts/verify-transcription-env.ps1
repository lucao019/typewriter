$ErrorActionPreference = 'Stop'
$hasFailure = $false

# Check for PATH corruption first
Write-Host "`n=== Verificando integridade do PATH ===" -ForegroundColor Cyan
$userPath = [Environment]::GetEnvironmentVariable('Path', 'User')
if ($userPath) {
    $corruptedEntries = $userPath -split ';' | Where-Object {
        $_ -match '\uFFFD' -or $_ -match 'TRANSCRI(?:\u00C3\u2021\u00C3\u0192O|\u00C3\u0192O)'
    }
    if ($corruptedEntries) {
        Write-Host "[AVISO] PATH contém entradas corrompidas:" -ForegroundColor Yellow
        foreach ($entry in $corruptedEntries) {
            Write-Host "  - $entry" -ForegroundColor Yellow
        }
        Write-Host "[SUGESTÃO] Execute .\scripts\setup-transcription-env.ps1 para limpar entradas corrompidas." -ForegroundColor Yellow
        Write-Host ""
    }
}

Write-Host "=== Verificando ferramentas ===" -ForegroundColor Cyan

$checks = @(
    @{ Name = 'ffmpeg'; Command = 'ffmpeg'; Args = '-version' },
    @{ Name = 'git'; Command = 'git'; Args = '--version' }
)

foreach ($check in $checks) {
    $cmd = Get-Command $check.Command -ErrorAction SilentlyContinue
    if (-not $cmd) {
        Write-Host "[FALTA] $($check.Name) não está no PATH." -ForegroundColor Red
        $hasFailure = $true
        continue
    }

    Write-Host "[OK] $($check.Name) encontrado em $($cmd.Source)" -ForegroundColor Green
}

$projectRoot = Split-Path -Parent $PSScriptRoot
$localWhisperPath = Join-Path $projectRoot 'tools\whisper.cpp\build\bin\Release\whisper-cli.exe'
$whisperCommand = Get-Command whisper-cli.exe -ErrorAction SilentlyContinue
$whisperExecutable = if ($whisperCommand) { $whisperCommand.Source } elseif (Test-Path $localWhisperPath) { $localWhisperPath } else { $null }

if ($whisperExecutable) {
    Write-Host "[OK] Whisper.cpp encontrado em $whisperExecutable" -ForegroundColor Green
    $previousErrorActionPreference = $ErrorActionPreference
    $ErrorActionPreference = 'Continue'
    try {
        & $whisperExecutable --help *> $null
        $whisperExitCode = $LASTEXITCODE
    }
    finally {
        $ErrorActionPreference = $previousErrorActionPreference
    }
    if ($whisperExitCode -eq 0) {
        Write-Host "[OK] whisper-cli.exe respondeu ao comando --help." -ForegroundColor Green
    }
    else {
        Write-Host '[FALHA] Whisper.cpp foi encontrado, mas não respondeu ao comando --help.' -ForegroundColor Red
        $hasFailure = $true
    }
}
else {
    Write-Host '[FALTA] whisper-cli.exe não está no PATH nem na instalação local do projeto.' -ForegroundColor Red
}

$smallModelPath = Join-Path $projectRoot 'tools\whisper.cpp\models\ggml-small.bin'
if (Test-Path $smallModelPath) {
    Write-Host "[OK] Modelo small encontrado em $smallModelPath" -ForegroundColor Green
}
else {
    Write-Host "[FALTA] Modelo small não encontrado em $smallModelPath" -ForegroundColor Red
    $hasFailure = $true
}

$ffmpegPath = Get-Command ffmpeg -ErrorAction SilentlyContinue
if ($ffmpegPath) {
    $ffmpegVersion = & $ffmpegPath.Source -version 2>&1
    if ($LASTEXITCODE -eq 0) {
        Write-Host "[OK] $($ffmpegVersion[0])" -ForegroundColor Green
    }
    else {
        Write-Host '[FALHA] FFmpeg foi encontrado, mas não respondeu ao comando -version.' -ForegroundColor Red
        $hasFailure = $true
    }
}

if ($hasFailure) {
    exit 1
}
