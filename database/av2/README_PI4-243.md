# PI4-243 — Seed e validações do modelo físico de 9 tabelas

## Dados fictícios

O `seed_dml.sql` preenche 54 linhas no banco de demonstração:

| Tabela | Linhas |
|---|---:|
| usuarios | 11 |
| compradores | 5 |
| artesaos | 4 |
| administradores | 3 |
| enderecos | 4 |
| produtos | 9 |
| pedidos | 6 |
| itens_vendidos | 9 |
| avaliacoes | 3 |
| **Total** | **54** |

Há pelo menos três registros em cada tabela. A sobreposição de papéis é demonstrada por `usuarios.id=201`, que existe tanto em `compradores` quanto em `artesaos`. Os nomes, e-mails `.test` e senhas são sintéticos.

## Verificadores e testes realizados

1. `validar_seed_estatico.py`: inspeção local de 9 tabelas, 54 registros, chaves, somas e sobreposição. Não substitui o PostgreSQL.
2. `verificar_modelo.sql`: confere 9 tabelas, 9 PKs, 9 FKs, 3 UNIQUEs, tipos relevantes e inexistência de FK direta Pedido–Artesão.
3. `verificar_povoamento.sql`: conta as 54 linhas; exige ≥3 por tabela, pedidos com itens, valores totais corretos, papel sobreposto e todos os 11 usuários do seed com ao menos um papel.
4. `testes_integridade.sql`: cinco situações inválidas bloqueadas por `ck_produtos_preco`, `fk_itens_vendidos_produtos`, `uq_avaliacoes_pedido`, `pk_enderecos` e `uq_itens_vendidos_pedido_produto`.
5. `testes_povoamento.sql`: confirma rejeição de status inválido, quantidade zero e e-mail duplicado; também verifica a sobreposição do usuário 201.

Os testes 4 e 5 utilizam `BEGIN`/`ROLLBACK`: a ausência de inserções permanentes é intencional. Mensagens `NOTICE: OK` indicam a constraint correta rejeitando a tentativa. Os scripts `erro_check_visivel.sql` e `erro_fk_visivel.sql` são específicos para exibir `ERROR:` nativo no vídeo e por isso retornam falha intencional.

## Evidência real já observada

Em 03/12/2026 o grupo executou os seis scripts contra `folcstore_av2_entregue_revisado9` no PostgreSQL 17 via Docker; todas as etapas terminaram de modo esperado e o seed efetivamente foi inserido. Os arquivos de verificação foram salvos sob `database/av2/evidencias_revisado9/` na máquina do grupo.

**A captura conjunta definitiva já foi realizada:** `evidencias_revisado9/20261203_211312/` contém `00_RESUMO.txt` e os seis logs de uma execução nova e isolada (`folcstore_av2_entregue_evidencias9`), com hashes SHA-256 e seis comandos aprovados. Não reexecutar `salvar_evidencias_revisado9.ps1` com o mesmo nome de banco, nem repetir DDL/seed em bases povoadas. Para a gravação, preparar uma **terceira base nova e vazia** com `preparar_demo.ps1`.

## Limites importantes

O verificador confere a coerência do seed, mas não cria gatilhos que mantenham `valor_total` sincronizado automaticamente com os itens de todos os pedidos futuros. A especialização total também é conferida no conjunto de teste, não imposta universalmente pelo DDL. Essas diferenças devem ser explicadas de forma transparente.
