#!/usr/bin/env python3
"""
Build and package Nexa Transcrição

Usage:
    python build.py [build|package|all]
    
Default: all (build + package)
"""

import subprocess
import sys
import os
from pathlib import Path

PROJECT_ROOT = Path(__file__).parent.absolute()
os.chdir(PROJECT_ROOT)

def run_command(cmd, description):
    """Run a command and report results"""
    print(f"\n{'='*70}")
    print(f"  {description}")
    print(f"{'='*70}\n")
    
    result = subprocess.run(cmd, shell=True)
    
    if result.returncode != 0:
        print(f"\n❌ ERRO: {description} falhou (exit code: {result.returncode})")
        return False
    
    print(f"\n✓ {description} concluído com sucesso!")
    return True

def main():
    action = sys.argv[1].lower() if len(sys.argv) > 1 else "all"
    
    if action not in ["build", "package", "all"]:
        print(f"Ação desconhecida: {action}")
        print("Use: build | package | all")
        sys.exit(1)
    
    print("\n╔══════════════════════════════════════════════════════════════════╗")
    print("║        Nexa Transcrição - Build & Package                       ║")
    print("╚══════════════════════════════════════════════════════════════════╝")
    print(f"\nDiretório: {PROJECT_ROOT}")
    print(f"Ação: {action}")
    
    success = True
    
    if action in ["build", "all"]:
        success = success and run_command(
            "npm run build",
            "Compilando TypeScript e React"
        )
    
    if success and action in ["package", "all"]:
        success = success and run_command(
            "npm run package",
            "Criando instalador Windows"
        )
    
    if success:
        print("\n╔══════════════════════════════════════════════════════════════════╗")
        print("║        ✓ BUILD CONCLUÍDO COM SUCESSO!                            ║")
        print("╚══════════════════════════════════════════════════════════════════╝")
        print(f"\n📦 Instalador: {PROJECT_ROOT / 'release' / 'Nexa Transcrição Setup 0.1.0.exe'}")
        print("\n⚠️  Próximos passos:")
        print("  1. Execute o instalador")
        print("  2. Um atalho será criado na Área de Trabalho")
        print("  3. Clique em 'Nexa Transcrição' para abrir o app")
        print("  4. Selecione um arquivo de vídeo/áudio e comece a transcrever!")
        sys.exit(0)
    else:
        print("\n❌ Processo interrompido por erro")
        sys.exit(1)

if __name__ == "__main__":
    main()
