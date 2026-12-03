# PI4-243 — Povoamento e validação do modelo entregue

O arquivo `seed_dml.sql` popula as **oito** tabelas com dados inteiramente fictícios e coerentes com `Conceptual model - BRMW.pdf` / `Logic model - BRMW.pdf`.

| Tabela | Registros esperados |
|---|---:|
| compradores | 4 |
| artesaos | 4 |
| administradores | 3 |
| enderecos | 6 |
| produtos | 12 |
| pedidos | 8 |
| itens_vendidos | 12 |
| avaliacoes | 4 |
| **Total** | **53** |

Todos têm pelo menos três registros. O script demonstra endereço com PK composta reiniciando o numerador por comprador, itens com PK composta e uma avaliação vinculada a cada um de quatro pedidos entregues. Cada pedido reúne produtos de um único artesão, como no desenho.

**Sequência de execução em banco PostgreSQL 17 vazio**:

1. `ddl.sql` — cria exatamente oito tabelas, nomeando PK/FK/UNIQUE/CHECK.
2. `verificar_modelo.sql` — confere as oito tabelas e as chaves compostas.
3. `seed_dml.sql` — 53 registros, `COMMIT` no final.
4. `verificar_povoamento.sql` — verifica ao menos 3 registros/tabela, soma dos itens, artesão e avaliações.
5. `testes_integridade.sql` e `testes_povoamento.sql` — tests negativos esperados, sem persistir dados inválidos.
6. `erro_check_visivel.sql` e `erro_fk_visivel.sql` — para vídeo, devem **falhar deliberadamente** e exibir `ERROR:` nativo.

A execução de `seed_dml.sql` sobre banco já populado é bloqueada intencionalmente, evitando duplicação. Faça os testes em **novo database vazio**, nunca sobre o banco anterior com 13 tabelas.

`senha` contém texto fictício de demonstração, não representa usuário autenticável.

A contagem e os resultados são **esperados segundo a revisão estática**, não logs reais de uma execução. Não substitua as evidências antigas por esses dados: execute os scripts contra seu PostgreSQL para gerar novos logs.
