-- TESTE NEGATIVO PARA O VIDEO: deve exibir ERROR nativo do PostgreSQL.
-- O pedido 1301 existe no seed; o produto 999999 nao existe.

INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
VALUES ('Teste erro FK', 'Artesao inexistente', 1, 50.00, 999999);
-- ERRO esperado: violates foreign key constraint "fk_itens_vendidos_produtos"
