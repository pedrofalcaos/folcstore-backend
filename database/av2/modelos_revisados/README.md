# Modelos revisados do FolcStore — AV2 de Banco de Dados

## Referências vigentes

- `Modelo_Conceitual_Revisado_Grupo.pdf` e `.png`: **imagem exata do último diagrama conceitual compartilhado pelo grupo**, convertida para PDF; não foi redesenhada. A propriedade *especialização sobreposta* deve permanecer configurada no projeto nativo de modelagem.
- `Modelo_Logico_Relacional_Revisado_9_Tabelas.pdf`, `.png` e `.svg`: modelo lógico relacional **alinhado aos campos, tipos e nove FKs do `../ddl.sql` realmente validado**.
- `.dot` e `.drawio`: fontes gráficas editáveis do modelo lógico. A versão `.drawio` é uma reconstrução editável baseada nos campos do DDL, não uma exportação nativa do brModelo.

## Mapeamento de identificadores

| Modelo conceitual | Modelo lógico/físico |
|---|---|
| `Usuario.idUsuario` | `usuarios.id` |
| `Avaliacao.idAvaliacao` | `avaliacoes.id` |
| `ItensVendidos.idItemVendido` | `itens_vendidos.id_item_vendido` |

**Atenção:** no SQL validado, `pedidos.status` é `VARCHAR(30)` com `CHECK`, não `INTEGER`; `itens_vendidos` usa `id_item_vendido` (PK) com `UNIQUE(id_pedido,id_produto)`; `enderecos` usa PK composta `(id_comprador,numerador)`.

As figuras representadas correspondem à revisão entregue pelo grupo e ao banco acadêmico. A versão nativa mais recente do brModelo não foi fornecida aqui junto da imagem final; caso a disciplina exija arquivo nativo, exporte esta revisão do editor original. Não apresente PDFs anteriores como modelos corrigidos.

**Limites:** as consultas de validação comprovam o seed, mas o DDL não usa trigger para garantir universalmente que todo pedido tenha itens ou que todo usuário assuma um papel. Os testes e o DBeaver confirmam 9 tabelas, 54 registros, 9 PKs, 9 FKs, 22 CHECKs e 3 UNIQUEs.
