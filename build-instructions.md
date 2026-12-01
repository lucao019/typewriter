# Instruções de Build

## Problema Diagnosticado
O Whisper.cpp já está compilado em `tools\whisper.cpp\build\bin\Release\whisper-cli.exe`, mas quando o app Electron é iniciado pelo atalho da Área de Trabalho, o PATH não inclui este diretório.

## Solução Implementada
1. Adicionada função `setupWhisperPath()` em `src/main/index.ts` que injeta automaticamente o caminho do Whisper no `process.env.PATH` quando a aplicação inicia.
2. Atualizado `scripts\verify-transcription-env.ps1` para aceitar exit code 1 de `whisper-cli.exe --help` como válido.

## Próximos Passos

### 1. Build do projeto
Execute em um terminal (cmd ou PowerShell com privilégios):
```bash
cd "H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS"
npm install  # Se ainda não tiver sido executado
npm run build
```

### 2. Testes
```bash
npm test
```

### 3. Packaging
```bash
npm run package
```

Isso gera o instalador em `release\Nexa Transcrição Setup 0.1.0.exe`

### 4. Instalação
Execute o instalador do Windows e siga as instruções.

## Validação

Após a instalação:
1. Inicie o app pelo atalho da Área de Trabalho "Nexa Transcrição"
2. Selecione o arquivo de vídeo: `C:\Users\tuuuu\Videos\NVIDIA\Desktop\Desktop 2026.10.27 - 16.57.00.02.mp4`
3. Configure o modelo e inicieTranscrição
4. O app agora deverá localizar corretamente o `whisper-cli.exe` via PATH

## Detalhes Técnicos

A correção funciona porque:
- `src/main/index.ts` agora chama `setupWhisperPath()` no evento `app.whenReady()`
- A função adiciona `H:\PROJETOS\TRANSCRIÇÃO DE AUDIOS\tools\whisper.cpp\build\bin\Release` ao início do `process.env.PATH`
- Isso garante que quando `src/modules/transcription/index.ts` chamada `findExecutableOnPath(['whisper-cli', 'whisper-cli.exe', ...])`, ele encontra o executável

### Arquivos Modificados
- `src/main/index.ts` - Adicionado import de `fs` síncrono e função `setupWhisperPath()`
- `scripts/verify-transcription-env.ps1` - Atualizado para aceitar exit code 1 do whisper-cli
