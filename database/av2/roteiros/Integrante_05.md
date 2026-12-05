# Integrante 5 — Povoamento, consultas e papéis sobrepostos

**Tempo reservado:** 08:00–10:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** seed_dml.sql; consulta em verificar_povoamento.sql; tabela de 9 contagens, JOIN pedido→item→produto→artesão; linha Usuario 201 em compradores e artesaos.

## Preparação

Pode utilizar o banco folcstore_av2_entregue_revisado9 já povoado. Não reexecutar seed. No terminal, só verificar_povoamento.sql.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Depois de criar as tabelas, preparamos um conjunto inteiramente fictício para testar os relacionamentos. Nosso seed contém cinquenta e quatro registros distribuídos em nove tabelas: onze usuários, cinco compradores, quatro artesãos, três administradores, quatro endereços, nove produtos, seis pedidos, nove itens vendidos e três avaliações. Cada tabela contém ao menos três linhas para viabilizar consultas e testes.

O dado mais interessante para o feedback do professor é o usuário duzentos e um. Ele está cadastrado na tabela usuarios, mas possui simultaneamente um registro na tabela compradores e outro em artesaos. Isso demonstra de forma prática a especialização sobreposta que escolhemos no modelo conceitual.

Também criamos pedidos com itens e preços unitários. O script verificar_povoamento compara o valor_total de cada pedido com a soma de quantidade vezes valor_unitario dos itens. Ele verifica ainda que nenhum pedido fictício ficou sem itens. Essas são validações sobre o conjunto povoado; não são gatilhos que atualizam os totais automaticamente.

Na consulta mostrada aqui, partimos do pedido, chegamos ao item vendido e ao produto, e então encontramos o artesão do produto. Não precisamos de id_artesao diretamente no pedido. O resultado reúne comprador, peça, artesão, quantidade, preço unitário e subtotal. Depois dessa conferência, o próximo integrante demonstrará os scripts sendo executados de fato no PostgreSQL, em um banco novo e isolado.

## Atenção na gravação

Apresentar a consulta, não alegar que todos os pedidos futuros têm totais consistentes sem lógica adicional.

