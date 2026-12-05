# Checklist de entrega — FolcStore AV2 — 9 tabelas

**Referência:** feedback do professor (nota anterior 8,0) e modelos revisados; prazo 07/12/2026.

## Concluído e demonstrado no terminal do grupo em 03/12/2026

- [x] SQL de 9 tabelas, sem relação direta `pedidos.id_artesao`.
- [x] Superclasse `usuarios` e três especializações; sobreposição demonstrada pelo usuário 201.
- [x] Identificadores próprios de `avaliacoes` e `itens_vendidos`; PK composta `enderecos`.
- [x] `ddl.sql` e `seed_dml.sql` com `COMMIT` no PostgreSQL 17.
- [x] 54 registros fictícios distribuídos em 9 tabelas; ao menos 3 por tabela.
- [x] `verificar_modelo.sql`, `verificar_povoamento.sql` e ambos os testes negativos controlados aprovados.
- [x] Arquivos de logs das quatro verificações gravados em `evidencias_revisado9/` na máquina do grupo.
- [x] Diagrama de 9 tabelas exibido no DBeaver e revisado visualmente no chat.

## Evidências e documentação concluídas em 03/12/2026

- [x] Executado `salvar_evidencias_revisado9.ps1` em banco novo, com `00_RESUMO.txt` de 6/6 OK.
- [x] Versionados os logs integrais em `evidencias_revisado9/20261203_211312/` (commit `26fc4bc`).
- [x] Diagrama de 9 tabelas exportado do DBeaver e versionado (`9cc014e`).
- [x] Atualizados READMEs e sete roteiros para a revisão de nove tabelas (`95c6c99`).
- [x] Modelos revisados incluídos em `modelos_revisados/` neste pacote (pendente apenas de aplicar/publicar este patch).

## Ainda necessário concluir

- [ ] Aplicar e publicar este patch dos modelos revisados no GitHub (ou anexar os PDFs revisados diretamente à entrega).
- [ ] Conferir se os commits `9cc014e`, `26fc4bc` e `95c6c99` estão na branch exigida para entrega (`main`, caso seja a indicada).
- [ ] Distribuir os sete roteiros individuais e ensaiar os tempos: cada membro fala pelo menos 1m30s; total 10–15min.
- [ ] Criar banco novo e vazio exclusivo da filmagem; gravar o DDL/seed e os dois erros nativos esperados.
- [ ] Conferir áudio, legibilidade, nomes, acesso ao vídeo e arquivos SQL exigidos; enviar até 07/12/2026.

## Atenção a limites

- O Prisma/Express não foi migrado ao banco acadêmico; dizer isso claramente.
- Total de pedido, presença de itens e especialização total são **conferidos no seed**, não garantidos universalmente por triggers no DDL.
- `ROLLBACK` ao fim de teste negativo controlado significa reversão intencional. `stderr` vazio em DDL/seed não é erro.
