# PI4-242 — Modelo físico PostgreSQL com base nos modelos entregues

**Fontes de verdade:** `Conceptual model - BRMW.pdf` e `Logic model - BRMW.pdf`, ambos exportados em 08/10/2026. Esta é uma **nova** versão acadêmica do SQL, baseada nos PDFs que efetivamente foram entregues no Módulo 1. Substitui o modelo acadêmico anterior de 13 tabelas. **Não altera o Prisma legado da aplicação.**

## Entidades mapeadas (8 tabelas)

| PDF lógico | PostgreSQL | Identificação / relação |
|---|---|---|
| Comprador | `compradores` | PK `id`; `email` UNIQUE |
| Artesao | `artesaos` | PK `id`; `email` UNIQUE |
| Administrador | `administradores` | PK `id`; `email` UNIQUE; sem FK (o PDF não liga essa entidade a outras) |
| Endereco | `enderecos` | PK composta (`id_comprador`, `numerador`), FK para comprador |
| Produto | `produtos` | PK `id`, FK `id_artesao` para artesão |
| Pedido | `pedidos` | PK `id`; FKs diretas `id_artesao` e `id_comprador`; atributos de entrega embutidos |
| ItensVendidos | `itens_vendidos` | PK composta (`id_pedido`,`id_produto`), ambas FKs |
| Avaliacao | `avaliacoes` | PK e FK `id_pedido`: no máximo uma avaliação por pedido |

## Decisões para tornar o modelo lógico executável

1. **Não há `usuarios`:** Comprador, Artesao e Administrador são entidades independentes nos PDFs. O modelo antigo tinha supertipo; **não** foi preservado nesta AV2.
2. **Endereços são dependentes do comprador:** `Endereco.numerador` + `Endereco.idComprador` compõem a PK, conforme as marcações no diagrama lógico. A coluna `numerador` identifica um endereço *dentro de cada comprador*.
3. **Pedido guarda rua, bairro, número, CEP, cidade e complemento:** exatamente como atributos de Pedido no modelo lógico. Não há FK de Pedido para Endereco. Assim, a entrega pode ter uma fotografia do endereço no momento da compra; a tabela Endereco serve como cadastro de endereços do comprador.
4. **Avaliação:** o diagrama lógico contém `idPedido` como FK, mas **não marca nenhuma PK**. Para atender ao requisito de integridade de entidade e à cardinalidade Pedido (1) / Avaliação (0..1), `id_pedido` foi declarado também PK. Essa é a única regularização estrutural indispensável.
5. **Valores monetários:** `preco`, `valor_total` e `valor_unitario` usam `NUMERIC(12,2)` no PostgreSQL, em vez de `INT` dos desenhos, seguindo a orientação da AV2.
6. **CEP:** usa `VARCHAR(8)`, em vez de INT no desenho, para preservar zeros à esquerda e validar oito dígitos.
7. **Status do pedido:** no desenho é `INT`, sem enumeração definida. O SQL mantém `INTEGER` e atribui o domínio `0=PENDENTE`, `1=CONFIRMADO`, `2=EM_PREPARACAO`, `3=ENVIADO`, `4=ENTREGUE`, `5=CANCELADO` com CHECK.
8. **Data:** o `DATETIME` do modelo foi convertido para `TIMESTAMPTZ`.
9. **Senhas:** o seed guarda **marcadores fictícios** em vez de credenciais reais. Em uma aplicação real, armazenaríamos hashes de senha corretamente gerados.
10. **Restrições:** chaves `pk_*`, `fk_*`, `uq_*` e `ck_*` são nomeadas; FKs de pedidos, produtos e itens usam `ON DELETE RESTRICT` para não apagar registros históricos por acidente, `enderecos` e `avaliacoes` usam `CASCADE` em relação à sua entidade identificadora.

## Relações garantidas

- Comprador 1:N Endereco — PK composta + FK.
- Comprador 1:N Pedido — FK.
- Artesao 1:N Produto — FK.
- Artesao 1:N Pedido — FK direta, exigida pelo desenho.
- Pedido N:M Produto — tabela associativa `itens_vendidos`.
- Pedido 1:0..1 Avaliacao — `id_pedido` como PK/FK.

## Restrições multi-tabela não implementadas com trigger

A modelagem física deixa intencionalmente para consultas/testes e/ou para a aplicação duas regras cruzadas: (a) `pedidos.valor_total = SUM(itens_vendidos.quantidade * valor_unitario)` e (b) o `id_artesao` do produto coincidir com o `id_artesao` do pedido onde foi vendido. Ambas são validadas no `verificar_povoamento.sql` para os dados da demonstração. Restrições `CHECK` convencionais não podem consultar outras tabelas, e a AV2 não exige obrigatoriamente triggers.

Também não há trigger que impeça avaliar um pedido não entregue; os dados do seed só avaliam pedidos entregues e a verificação confirma isso. O diagrama não explicita essa regra.

**Importante:** a UI/Express/Prisma presentes no mesmo repositório representam uma evolução distinta da aplicação. A execução da AV2 usa **PostgreSQL isolado** e os scripts desta pasta; não rodar `prisma db push`/`prisma migrate` no banco da AV2.
