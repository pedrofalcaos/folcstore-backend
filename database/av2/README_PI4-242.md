# PI4-242 — Modelo físico PostgreSQL revisado (9 tabelas)

## Objetivo e vínculo com o feedback docente

A primeira versão de modelos conceitual/lógico recebeu nota 8,0, com quatro pontos: administrador sem função aparente, relação redundante Artesão–Pedido, falta de generalização, e identificação insuficiente em Avaliação/Itens Vendidos. O novo DDL da pasta `database/av2` aplica as decisões seguintes:

| Feedback | Implementação revisada |
|---|---|
| Administrador isolado | `administradores.id_usuario` é PK/FK de `usuarios.id` |
| Relação direta Artesão–Pedido | `pedidos` **não** possui `id_artesao`; artesão é obtido por `pedidos → itens_vendidos → produtos → artesaos` |
| Generalização/especialização | `usuarios` (nome, email, senha) com subclasses `compradores`, `artesaos` e `administradores` |
| Identificadores | PK independente `avaliacoes.id` e PK independente `itens_vendidos.id_item_vendido` |

A especialização é **sobreposta**: a mesma chave de `usuarios` pode aparecer em mais de uma subclasse. O seed demonstra usuário `201` simultaneamente comprador e artesão. A especialização **total** (todo usuário deve possuir ao menos um papel) é conferida no seed pelo validador, mas não está integralmente garantida por uma constraint declarativa de esquema; implementar garantia universal exigiria lógica adicional.

## Modelos revisados que acompanham este DDL

- [Conceitual revisado do grupo](modelos_revisados/Modelo_Conceitual_Revisado_Grupo.pdf) — imagem da versão final compartilhada pelo grupo, convertida para PDF.
- [Modelo lógico relacional de 9 tabelas](modelos_revisados/Modelo_Logico_Relacional_Revisado_9_Tabelas.pdf) — nomes e tipos compatíveis com o SQL aprovado. Fontes editáveis `.dot` e `.drawio` na mesma pasta.
- Os PDFs anteriores ao feedback foram preservados como histórico em `modelos_historicos/`, e não devem ser entregues como a versão revisada.

No desenho conceitual, `idAvaliacao` equivale a `avaliacoes.id` no DDL e `idItemVendido` a `itens_vendidos.id_item_vendido`. O modelo relacional adotado usa `pedidos.status VARCHAR(30)`; não utilizar a ilustração antiga que apresentava tipo inteiro.

## Estrutura do esquema

| Tabela | Chave primária | Principais vínculos/regras |
|---|---|---|
| `usuarios` | `id` | `email` UNIQUE |
| `compradores` | `id_usuario` | FK → usuarios |
| `artesaos` | `id_usuario` | FK → usuarios; biografia |
| `administradores` | `id_usuario` | FK → usuarios |
| `enderecos` | (`id_comprador`, `numerador`) | FK → compradores; CEP em 8 dígitos |
| `produtos` | `id` | FK → artesaos; estoque ≥ 0; preço > 0 |
| `pedidos` | `id` | FK → compradores; status textual e total ≥ 0; endereço copiado no pedido |
| `itens_vendidos` | `id_item_vendido` | FK → pedidos e produtos; UNIQUE (`id_pedido`,`id_produto`); quantidade > 0 |
| `avaliacoes` | `id` | FK → pedidos; UNIQUE (`id_pedido`); nota 1 a 5 |

**Total estrutural observado:** 9 PKs, 9 FKs, 22 restrições CHECK e 3 UNIQUE, além de quatro índices adicionais. Valores monetários usam `NUMERIC(12,2)`; CEP, `VARCHAR(8)`; `pedidos.status`, `VARCHAR(30)` com domínio de seis valores (`PENDENTE`, `CONFIRMADO`, `EM_PREPARACAO`, `ENVIADO`, `ENTREGUE`, `CANCELADO`). Não usar números de status da versão anterior.

**Nuance importante:** depois de remover `pedidos.id_artesao`, um pedido **pode** reunir itens de diferentes artesãos. A consulta junta cada item ao artesão do respectivo produto. Os totais e a exigência de ao menos um item por pedido são validados pelos scripts de auditoria; o DDL isoladamente não os obriga em todas as operações futuras (não há triggers específicos para isso).

## Execução segura

O DDL deve ser executado **uma única vez em um banco novo e vazio**; sua guarda bloqueia banco com tabelas. Crie outro banco isolado via `preparar_demo.ps1` e, depois, execute `ddl.sql` com `ON_ERROR_STOP=1`. Veja `README_PI4-244.md` e `RELATORIO_VALIDACAO_REVISADO9.md`.

O Prisma/Express permanece em outra camada do repositório; nenhum arquivo da aplicação foi migrado por estes scripts acadêmicos.
