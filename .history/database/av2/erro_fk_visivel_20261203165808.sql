-- TESTE NEGATIVO PARA O VIDEO: o erro abaixo e ESPERADO.
-- id_pedido 501 existe, mas id_produto 999999 nao existe.
INSERT INTO public.pedidos (
    status, valor_total, rua, numero, bairro, cidade, cep, id_comprador, id_artesao, id_endereco
) VALUES (
    'PENDENTE', 50.00, 'Rua Teste', 1, 'Bairro', 'Recife', '50000000', 101, 999999, 601
);
-- ERRO esperado: violates foreign key constraint "fk_itens_vendidos_produtos"
