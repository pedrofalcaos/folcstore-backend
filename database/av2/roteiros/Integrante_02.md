# Integrante 2 — Modelo conceitual, lógico e feedback do professor

**Tempo reservado:** 02:00–04:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** Modelo conceitual atualizado; depois modelo lógico sem o balão de regra importante; destaque Usuario, Comprador, Artesao, Administrador, Pedido e ItensVendidos.

## Preparação

Usar `../modelos_revisados/Modelo_Conceitual_Revisado_Grupo.pdf` e `../modelos_revisados/Modelo_Logico_Relacional_Revisado_9_Tabelas.pdf`, nunca os PDFs de outubro. Conferir que a especialização é sobreposta. O diagrama lógico representa a implementação SQL validada, incluindo `pedidos.status VARCHAR(30)` e a PK `id_item_vendido`.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Vou explicar a evolução dos modelos conceitual e lógico. Nosso primeiro desenho recebeu nota oito, com quatro observações. A primeira era que Administrador aparecia isolado; a terceira indicava que Comprador, Artesão e Administrador deveriam compartilhar uma generalização. Resolvemos os dois pontos criando a entidade Usuario, que concentra identificador, nome, e-mail e senha. Comprador, Artesão e Administrador passaram a ser especializações desse mesmo usuário.

Escolhemos a especialização sobreposta porque, no marketplace, uma pessoa pode comprar peças e também vender como artesão. Essa regra será demonstrada no banco com o usuário de identificador duzentos e um, cadastrado simultaneamente nos dois papéis.

A segunda observação do professor tratava da ligação redundante entre Artesão e Pedido. Nós a removemos: cada pedido possui itens vendidos; cada item aponta para um produto; e cada produto pertence a um artesão. Assim podemos descobrir o responsável por uma peça sem duplicar o relacionamento no pedido. Como consequência, um pedido também pode conter produtos de artesãos diferentes.

Por último, a avaliação e os itens vendidos receberam identificadores próprios, que tornam suas ocorrências inequívocas. Também mantivemos a unicidade de uma avaliação por pedido e do par pedido e produto dentro dos itens. O modelo lógico traduz essas escolhas em chaves primárias e estrangeiras. Na próxima parte, veremos a mesma estrutura realmente criada no PostgreSQL e exibida pelo DBeaver.

## Atenção na gravação

Não chamar o total de especializações de garantia universal do DDL. Diferenciar identidade compartilhada de papel sobreposto.

