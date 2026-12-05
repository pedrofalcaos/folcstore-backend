-- TESTE NEGATIVO PARA O VIDEO: deve exibir ERROR nativo do PostgreSQL.
-- O pedido 1301 existe no seed; o produto 999999 nao existe.
-- Execute APOS o seed: a insercao falha e nao altera o banco.
-- erro_fk_visivel.sql (ja que pedidos nao tem mais id_artesao, testa FK em produtos.id_artesao)
INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
VALUES ('Teste erro FK', 'Artesao inexistente', 1, 50.00, 999999);
-- ERRO esperado: violates foreign key constraint "fk_itens_vendidos_produtos"
