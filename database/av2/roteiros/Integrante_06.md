# Integrante 6 — Execução real: DDL, seed e validações

**Tempo reservado:** 10:00–12:00 (~2 minutos; fala mínima de 1min30s)  
**Identificação no início:** falar o nome completo.  
**O que mostrar:** VS Code PowerShell: conferir banco novo vazio, executar DDL, verificador, seed, povoamento; mostrar 9 CREATE TABLE, COMMIT e OK 54 registros.

## Preparação

ANTES de gravar, criar banco exclusivo novo com preparar_demo.ps1 -Database folcstore_av2_entregue_demo9. Se existir, escolher demo9b e ajustar $base. Não reusar o revisado9 povoado.

## Fala completa sugerida

Olá, meu nome é [NOME COMPLETO]. Agora vou mostrar a execução real dos scripts no PostgreSQL dezessete. Para evitar qualquer mistura com os bancos anteriores, primeiro preparamos um banco separado e vazio dentro do mesmo contêiner Docker. O comando de consulta às tabelas confirma que ele ainda não contém relações.

Em seguida executamos o DDL. Aqui aparecem nove instruções CREATE TABLE e, no final, o COMMIT. Isso significa que a transação de criação foi concluída. Depois rodamos o verificador de estrutura, que confere exatamente nove tabelas, nove chaves primárias, nove estrangeiras e os demais tipos e constraints esperados.

Agora carregamos o seed, também dentro de uma transação. As saídas INSERT mostram as inserções nas nove tabelas e novamente vemos COMMIT. O script de povoamento retorna as contagens: onze usuários, cinco compradores, quatro artesãos, três administradores, quatro endereços, nove produtos, seis pedidos, nove itens vendidos e três avaliações. A soma é cinquenta e quatro registros.

O próprio verificador emite uma mensagem OK afirmando que os pedidos do exemplo têm itens, que as somas de valores estão corretas e que o usuário duzentos e um ocupa os papéis de comprador e artesão. Por último, os dois scripts de teste controlado exibem mensagens NOTICE OK e terminam em ROLLBACK, porque as inserções inválidas não devem permanecer no banco. Assim, comprovamos tanto a estrutura como o povoamento real, sem modificar os bancos que já foram validados anteriormente. O próximo integrante encerrará com duas falhas nativas esperadas.

## Atenção na gravação

Se faltar tempo, mostrar os logs completos da execução já registrada; não cortar o momento em que aparece COMMIT. Nunca reexecutar DDL e seed em banco já povoado.

