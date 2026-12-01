import { describe, expect, it } from 'vitest';
import { buildDeveloperPrompt } from './developer-prompt';

describe('buildDeveloperPrompt', () => {
  it('includes the developer mindset, source filename, and original transcript', () => {
    const prompt = buildDeveloperPrompt('implementation', 'Adicionar login local.', 'ideia.wav');

    expect(prompt).toContain('GitHub Copilot');
    expect(prompt).toContain('CONTEXTO → SOLUÇÃO → EXECUÇÃO → TESTE → RESULTADO');
    expect(prompt).toContain('Áudio de origem: ideia.wav');
    expect(prompt).toContain('<transcricao>\nAdicionar login local.\n</transcricao>');
    expect(prompt).toContain('solicitação clara de implementação');
  });

  it('adds security-specific guidance without changing the transcript', () => {
    const transcript = 'Adicionar autenticação de dois fatores.';
    const prompt = buildDeveloperPrompt('security', transcript, 'seguranca.mp3');

    expect(prompt).toContain('controle/recurso de segurança');
    expect(prompt).toContain('credenciais');
    expect(prompt).toContain(`<transcricao>\n${transcript}\n</transcricao>`);
  });
});
