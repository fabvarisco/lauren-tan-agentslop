---
name: verify-project
description: TEMPLATE de skill de verificação — como subir o app, checar a instância, exercitar a feature, guardar evidência e limpar. Gere a versão real do projeto com o workflow create-verification-skill do pstack.
---

> Este arquivo é um **modelo**. Depois do preflight no projeto alvo, peça ao Cursor (com o pstack instalado): "use o workflow create-verification-skill do pstack neste repo" e substitua este conteúdo pelas instruções reais, **executadas de ponta a ponta uma vez**.

## Launch
- Entrar no ambiente: `nix develop` / `devenv shell` (se houver) — sem Docker.
- Instalar dependências: `<comando do README>`
- Seed de dados: `<comando>`
- Subir o app em background: `<comando>`; readiness: `<URL/porta que responde>`

## Doctor
- Confirmar que a instância em execução é desta tarefa (porta, PID, SHA em uso).
- Detectar ambiente inutilizável (seed ausente, API fora do ar) e parar com `BLOCKED`.

## Drive
- Como exercitar a feature: testes existentes (`<comando>`) ou ações no navegador/CLI.

## Evidence
- Salve comandos, exit codes, logs e screenshots em `<pasta>`; descreva o que demonstra sucesso.

## Cleanup
- Pare **apenas** os processos criados por esta execução. Preserve a evidência.

## Features
- Mapa por feature em `features/<nome>.md`: estado inicial, rota/entrypoint, seletores, ações, resultado esperado, condições de falha.
