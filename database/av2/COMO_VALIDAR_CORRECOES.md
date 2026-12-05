# Como validar a versão revisada (9 tabelas)

**A validação real já foi concluída em 03/12/2026.** A referência definitiva é `evidencias_revisado9/20261203_211312/00_RESUMO.txt`, com os seis scripts aprovados, 9 tabelas e 54 registros.

Para conferência de leitura no PostgreSQL já povoado, executar somente `verificar_modelo.sql`, `verificar_povoamento.sql`, `testes_integridade.sql` ou `testes_povoamento.sql` (os dois últimos usam `ROLLBACK`).

**Não execute novamente** `ddl.sql` nem `seed_dml.sql` nos bancos `folcstore_av2_entregue_revisado9`, `folcstore_av2_entregue_evidencias9` ou `folcstore`. Para a gravação, `README_PI4-244.md` orienta a preparar um **novo banco vazio** exclusivo.

Modelo conceitual e modelo lógico atuais: `modelos_revisados/`. Os PDFs de outubro foram arquivados em `modelos_historicos/`.
