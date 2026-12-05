# Integrante 4 — DDL, tipos de dados e restrições

**Tempo reservado:** 06:00–08:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** VS Code no ddl.sql: CREATE TABLE usuarios, especializações, enderecos, itens_vendidos, avaliacoes, pedidos.status; ao fim verificar_modelo.sql.

## Preparação

Abrir os arquivos sem editá-los. A saída esperada do verificador é 9 PKs, 9 FKs, 22 CHECKs e 3 UNIQUEs.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Vou detalhar o script de criação do modelo físico. O DDL utiliza transação e começa verificando se o banco está vazio. Essa proteção evita misturar tabelas antigas com a estrutura nova. Em seguida criamos as nove tabelas, suas chaves e os índices necessários.

Na tabela usuarios, o e-mail é único e os campos de identidade não podem ficar vazios. As tabelas compradores, artesaos e administradores usam id_usuario tanto como chave primária quanto como chave estrangeira. Essa escolha liga cada especialização ao registro comum sem repetir nome, senha e e-mail.

Em enderecos, a chave primária é formada por id_comprador e numerador. Em itens_vendidos, usamos uma chave própria, id_item_vendido, e uma regra UNIQUE para impedir repetir o mesmo produto em um mesmo pedido. Em avaliacoes, também existe identificador próprio, e outra restrição UNIQUE impede mais de uma avaliação do mesmo pedido.

Para os valores monetários escolhemos NUMERIC com duas casas decimais, evitando imprecisão de ponto flutuante. Os preços e quantidades possuem CHECKs que proíbem valores inválidos. Já o status do pedido é textual, com os valores aceitos PENDENTE, CONFIRMADO, EM_PREPARACAO, ENVIADO, ENTREGUE e CANCELADO. Nossos testes contabilizaram nove chaves primárias, nove estrangeiras, vinte e duas restrições CHECK e três de unicidade. O próximo integrante mostrará os dados fictícios e as consultas que comprovam a consistência do povoamento.

## Atenção na gravação

Não dizer que CHECK garante total igual à soma dos itens nem obrigatoriedade de pelo menos um item: isso é conferido pelo verificador, não por trigger.

