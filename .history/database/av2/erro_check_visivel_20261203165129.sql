-- TESTE NEGATIVO PARA O VIDEO: o erro abaixo e ESPERADO.
-- Execute em sessao psql apos o seed. O banco devera rejeitar o INSERT.
INSERT INTO produtos(id_artesao,nome,estoque,descricao,preco)
VALUES (201,'Produto invalido - preco negativo',2,'Erro proposital de CHECK',-10.00);
-- ERRO esperado: violates check constraint "ck_produtos_preco"
