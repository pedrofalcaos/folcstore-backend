# Integrante 7 — Erros nativos de integridade e conclusão

**Tempo reservado:** 12:00–14:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** PowerShell com erro_check_visivel.sql retornando ck_produtos_preco e erro_fk_visivel.sql retornando fk_produtos_artesaos. Depois a lista de correções atendidas.

## Preparação

Usar um banco já povoado da versão de 9 tabelas; executar os dois SQLs isoladamente com ON_ERROR_STOP=1. Falha e código !=0 são esperados.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Para encerrar, vamos demonstrar por que as restrições de integridade do PostgreSQL são importantes. Primeiro tentamos inserir um produto com preço negativo. A operação não é aceita e o terminal mostra um erro de violação da restrição ck_produtos_preco. A regra foi definida no próprio banco e impede que valores incompatíveis com o cadastro sejam gravados.

No segundo exemplo tentamos registrar um produto apontando para um artesão inexistente. O banco também rejeita a inserção, agora com a constraint de chave estrangeira fk_produtos_artesaos. Esse teste comprova que não podemos criar um produto que referencia um artesão ausente. As mensagens ERROR e os códigos de falha são intencionais nesta demonstração: significam que o PostgreSQL protegeu a integridade dos dados, não que os scripts principais falharam.

Além dos dois erros mostrados, executamos testes controlados de status inválido, quantidade zero, e-mail duplicado, avaliação duplicada e repetição de chave composta. Eles terminaram em ROLLBACK, preservando o conteúdo do banco. Também validamos a especialização sobreposta e a ligação entre pedidos, itens, produtos e artesãos.

Dessa maneira, atendemos aos quatro pontos observados pelo professor: o administrador foi integrado à superclasse Usuario, a ligação redundante Artesão–Pedido foi removida, aplicamos a generalização com papéis sobrepostos e definimos identificadores próprios em avaliação e itens vendidos. O resultado é um modelo físico de nove tabelas, com cinquenta e quatro registros fictícios e testes executados no PostgreSQL. Obrigado pela atenção.

## Atenção na gravação

Erros esperados: ck_produtos_preco e fk_produtos_artesaos. NÃO dizer fk_itens_vendidos_produtos nesta demonstração, pois o SQL visível usa produto com artesão inexistente.

