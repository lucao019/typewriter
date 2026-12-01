@echo off
cd /d "H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS"
echo === Nexa Transcrição - Empacotamento ===
echo.
echo Criando instalador Windows...
call C:\Program Files\nodejs\npm.cmd run package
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
