Byanca, o contrato `docs/work-items/issue-<n>.md` está **aprovado por mim** (SHA inicial `<sha>`).

Lance os workers como **Cursor cloud agents**, um por tarefa do contrato (cada um numa VM e branch própria `ai-team/issue-<n>-<worker>`):
- tarefas independentes em paralelo; dependentes em sequência;
- cada um recebe: repo + branch base, SHA inicial, caminho do contrato, tarefa exata, arquivos que possui, interfaces, critérios, checks exigidos e o formato `docs/templates/handoff.md`;
- cada worker confirma que o SHA inicial bate antes de editar e **commita** o que entregar;
- um único escritor por branch; mudança de contrato ou de escopo volta para mim, não é decidida pelo worker.

Pode usar `/poteto-mode <tarefa> <como verificar>` do pstack dentro do cloud agent, se o plugin estiver instalado.

Registre para cada run: link do run, branch, owner e status. Pare duplicatas (dois runs na mesma tarefa). Me avise quando todos entregarem ou se algum travar.
