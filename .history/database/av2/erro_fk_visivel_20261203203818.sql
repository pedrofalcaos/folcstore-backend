-- TESTE NEGATIVO PARA O VIDEO: deve exibir ERROR nativo do PostgreSQL.
-- O pedido 1301 existe no seed; o produto 999999 nao existe.
-- O artesao 999999 nao existe em artesaos.
-- ERRO esperado: violates foreign key constraint "fk_produtos_artesaos"
INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
VALUES ('Teste erro FK', 'Artesao inexistente', 1, 50.00, 999999);
-- ERRO esperado: violates foreign key constraint "fk_itens_vendidos_produtos"
