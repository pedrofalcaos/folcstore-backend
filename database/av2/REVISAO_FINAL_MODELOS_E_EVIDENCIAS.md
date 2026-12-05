# Revisão documental da AV2 — atualização em 04/12/2026

## Situação final comprovada

- PostgreSQL 17: **9 tabelas, 54 linhas, 9 PKs, 9 FKs, 22 CHECKs, 3 UNIQUEs**.
- `ddl.sql` + `seed_dml.sql` e verificadores/testes executados com 6/6 OK no banco novo `folcstore_av2_entregue_evidencias9`, em 03/12/2026 às 21:13 (-03:00).
- Evidências definitivas: `evidencias_revisado9/20261203_211312/` (commit `26fc4bc`).
- Diagrama físico real do DBeaver: `diagrama_folcstore_dbeaver.png` (commit `9cc014e`).
- SQL/documentação/roteiros da revisão: commit `95c6c99` na branch `feacture/sql`.
- Os hashes do `00_RESUMO.txt` já foram comparados com os arquivos de execução usados no ZIP da revisão.

## O que este patch resolve

1. O modelo conceitual **mais recente** do grupo foi colocado em `modelos_revisados/` em PNG e PDF, derivado da captura enviada pelo grupo.
2. O modelo lógico relacional foi gerado conforme o DDL realmente validado; status textual (`VARCHAR(30)`), `itens_vendidos.id_item_vendido` e tamanhos/tipos das colunas correspondem ao banco. Inclui PDF, PNG, SVG, fonte Graphviz `.dot` e um `.drawio` com objetos de tabelas e relacionamentos editáveis. Não é exportação nativa do brModelo.
3. PDFs anteriores foram movidos para `modelos_historicos/` (o Git precisa registrar a movimentação), sem eliminar material histórico.
4. Checklists/READMEs/relatório passaram a reconhecer que os seis logs definitivos **já foram gerados e versionados**; explicam que somente a gravação do vídeo e a publicação deste patch dependem do grupo.

## O que ainda depende do grupo

- Aplicar/publicar este patch no GitHub e, se necessário, integrar a branch `feacture/sql` à `main`.
- Se o professor solicitar o arquivo **nativo do brModelo**, exportar os modelos revisados na ferramenta original; o material aqui inclui PDF/imagem, não um `.brM3` de versão mais recente.
- Gravar o vídeo (10–15 minutos, 7 integrantes com no mínimo 1min30s e **nome completo** em cada fala), demonstrar DDL e seed em banco novo/vazio e **dois erros nativos** (`CHECK` e `FK`), disponibilizar vídeo pelo link e entregar `ddl.sql`/`seed_dml.sql` até 07/12/2026.

## Limites e transparência

O SQL acadêmico não foi migrado para o Prisma/Express. O verificador garante a consistência dos dados fictícios carregados, mas o DDL não tem triggers para manter todo pedido com itens, recalcular todo `valor_total` ou impor especialização total a qualquer usuário futuro. Não afirmar o contrário na apresentação.
