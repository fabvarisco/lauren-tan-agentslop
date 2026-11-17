Verifique a implementação integrada contra o contrato aprovado. SHA candidato: `<sha>` (de `scripts/record-sha.sh`).

1. Delegue ao `test-engineer`:
   - confirme HEAD == SHA candidato;
   - rode build, lint, tipos e testes exigidos; exercite cada critério;
   - verifique interações reais frontend/backend quando couber;
   - devolva comandos, exit codes, saída relevante e bloqueios; **não modifique código**.
2. Depois delegue ao `code-reviewer`: contrato, SHA candidato, lista de arquivos e a evidência do test-engineer. Veredicto `PASS`/`FAIL`/`BLOCKED`.
3. Confirme que o checkout continuou limpo e o HEAD == SHA candidato.

Se falhar: atribua cada defeito ao worker responsável → integre a correção via release-engineer → novo SHA → repita verificação e review. **Máx. 2 ciclos.**
Não enfraqueça testes. Não avance para entrega com check falhando, bloqueado ou não verificado.
