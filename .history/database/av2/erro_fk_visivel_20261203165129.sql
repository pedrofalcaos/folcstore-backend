-- TESTE NEGATIVO PARA O VIDEO: o erro abaixo e ESPERADO.
-- id_pedido 501 existe, mas id_produto 999999 nao existe.
INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
VALUES (501,999999,1,25.00);
-- ERRO esperado: violates foreign key constraint "fk_itens_vendidos_produtos"
