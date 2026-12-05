-- TESTE NEGATIVO PARA O VIDEO: o erro abaixo e ESPERADO.
-- Execute em sessao psql apos o seed. O banco devera rejeitar o INSERT.
INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
VALUES ('Teste erro CHECK', 'Preco invalido', 1, -10.00, 201);
-- ERRO esperado: violates check constraint "ck_produtos_preco"
