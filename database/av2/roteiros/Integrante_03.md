# Integrante 3 — Diagrama físico e relacionamentos no DBeaver

**Tempo reservado:** 04:00–06:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** Diagrama real do banco folcstore_av2_entregue_revisado9 com as nove tabelas visíveis; ampliar as tabelas usuarios, especializações, enderecos, itens_vendidos e avaliacoes.

## Preparação

DBeaver: 127.0.0.1:5433, banco folcstore_av2_entregue_revisado9, usuário folcstore. Não editar tabelas; só ER Diagram.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Aqui está o diagrama físico do banco criado no PostgreSQL, visualizado pelo DBeaver. São nove tabelas e nove chaves estrangeiras, como confirmou nosso verificador de estrutura. A tabela usuarios aparece à direita e se liga a compradores, artesaos e administradores. Essas três ligações representam a implementação da generalização: cada perfil utiliza como chave primária o mesmo identificador de usuario, que também é uma chave estrangeira.

Logo abaixo, compradores se relaciona com enderecos e pedidos. Em enderecos usamos uma chave primária composta pelo identificador do comprador e pelo numerador. Isso permite numeradores iguais para compradores diferentes, mas impede repetir o mesmo numerador dentro de um único comprador.

Na parte de vendas, pedidos se liga a itens_vendidos, e itens_vendidos também se liga a produtos. Cada item vendido tem seu próprio identificador, id_item_vendido, e guardamos também a quantidade e o valor unitário da operação. A tabela produtos aponta para artesaos. Reparem que pedidos não aponta diretamente para artesaos; o vínculo é obtido a partir dos produtos presentes em cada item vendido.

Por fim, avaliacoes tem seu próprio identificador e uma chave estrangeira para o pedido. A restrição de unicidade permite no máximo uma avaliação por pedido. Esse diagrama é uma visualização real do PostgreSQL, não uma imagem montada para ilustrar o projeto. Na próxima apresentação, veremos como essas relações foram definidas no script de criação SQL.

## Atenção na gravação

Mostrar visualmente a PK composta e as PKs próprias. O DBeaver pode ocultar índices; mencionar que as demais constraints são conferidas por scripts.

