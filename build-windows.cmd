@echo off
cd /d "H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS"
echo === Nexa Transcrição - Build e Package ===
echo.

echo Executando build...
call npm run build
if errorlevel 1 (
    echo ERRO: Build falhou
    pause
    exit /b 1
)

echo.
echo Build concluído com sucesso!
echo.
echo Executando package...
call npm run package
if errorlevel 1 (
    echo ERRO: Package falhou
    pause
    exit /b 1
)

echo.
echo === Sucesso! ===
echo Instalador disponível em: release\Nexa Transcrição Setup 0.1.0.exe
echo.
pause
