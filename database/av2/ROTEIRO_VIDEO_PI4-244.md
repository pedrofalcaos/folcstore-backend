# PI4-244 — Roteiro atualizado para os modelos entregues (8 entidades)

**Duração:** ~14 minutos, 7 integrantes, ~2 minutos cada. Cada um inicia dizendo nome completo. Confira o tempo efetivo de voz: mínimo 1min30s por pessoa.

| Integrante | Tempo | Mostre na tela | Ideia principal da fala |
|---|---|---|---|
| 1 | 00:00–02:00 | FolcStore aberto: catálogo, página de produto e carrinho (somente se funcional na máquina) | Problema do marketplace de artesanato e como banco evita inconsistência |
| 2 | 02:00–04:00 | `Conceptual model - BRMW.pdf` e `Logic model - BRMW.pdf` | 8 entidades; compradores/artesãos/admins independentes nos modelos entregues |
| 3 | 04:00–06:00 | DBeaver ER Diagram; `enderecos`, `itens_vendidos`, `avaliacoes` | PKs compostas, N:M de pedido/produto, avaliação 1 para 0 ou 1 |
| 4 | 06:00–08:00 | `ddl.sql` no VS Code | FKs, `ON DELETE`, `NUMERIC(12,2)`, `VARCHAR(8)` CEP, CHECK status e valores |
| 5 | 08:00–10:00 | `seed_dml.sql` e consulta `verificar_povoamento.sql` | 53 registros fictícios em 8 tabelas; vendas completas com preço e artesão coerentes |
| 6 | 10:00–12:00 | Terminal PowerShell | Criar as 8 tabelas, confirmar `\dt`, carregar o seed e validar as contagens |
| 7 | 12:00–14:00 | Terminal PowerShell exibindo as duas falhas esperadas | `CHECK` rejeita preço negativo; `FOREIGN KEY` rejeita produto inexistente; conclusão |

## Fala orientativa principal do integrante 1

"O FolcStore organiza a comercialização de peças artesanais. Na interface podemos conhecer alguns produtos e percorrer o processo de compra. Esses fluxos precisam de dados consistentes de comprador, artesão, produto, pedido e itens vendidos. A entrega de Banco de Dados documenta oito entidades correspondentes aos modelos conceitual e lógico que o grupo apresentou no primeiro módulo. O SQL PostgreSQL será demonstrado em separado, pois a aplicação e o banco acadêmico ainda não foram integralmente integrados."

## Fala de transição do integrante 2

"Agora apresentamos os modelos conceitual e lógico efetivamente entregues. Eles distinguem as entidades Comprador, Artesao, Administrador, Endereco, Produto, Pedido, ItensVendidos e Avaliacao. O objetivo da nossa implementação não é reproduzir todas as funcionalidades da aplicação, mas traduzir com fidelidade essas oito entidades para o PostgreSQL."

## Observações para os demais

- **3:** `enderecos` tem PK `(id_comprador,numerador)`; `itens_vendidos`, PK `(id_pedido,id_produto)`; `avaliacoes` é PK/FK `id_pedido` para garantir uma por pedido.
- **4:** a regra de valores monetários exige `NUMERIC`, mesmo que o PDF lógico tenha INT; status mantém inteiro com domínio de 0 a 5.
- **5:** demonstrar a soma de itens por pedido e artesãos alinhados, usando `verificar_povoamento.sql`.
- **6:** antes da gravação, executar `preparar_demo.ps1` para ter o banco limpo; durante a filmagem, executar o DDL/seed conforme `README_PI4-244.md`.
- **7:** erros são *propositais* e encerram com código de falha; mostrar o nome das constraints no terminal.

**Não utilize as falas antigas de 13 tabelas ou 101 registros:** não correspondem à versão baseada nos PDFs entregues.
