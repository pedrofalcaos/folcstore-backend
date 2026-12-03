-- Testes com capturas de erro via SQLSTATE: nao deixam dados invalidos persistidos.
-- Para demonstrar mensagens nativas ERROR no video, use erro_check_visivel.sql
-- e erro_fk_visivel.sql (e nao este arquivo, que exibe NOTICE).
BEGIN;

DO $$
BEGIN
    BEGIN
        INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
        VALUES ('Produto Invalido', 'Preco negativo', 1, -10.00, 201);
        RAISE EXCEPTION 'Falha esperada: CHECK de preco nao bloqueou valor negativo.';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE 'OK teste 1: CHECK bloqueou produto com preco negativo.';
    END;

    BEGIN
        INSERT INTO public.pedidos (
            status, valor_total, rua, numero, bairro, cidade, cep, id_comprador, id_artesao, id_endereco
        ) VALUES (
            'PENDENTE', 50.00, 'Rua Teste', 1, 'Bairro', 'Recife', '50000000', 101, 999999, 601
        );
        RAISE EXCEPTION 'Falha esperada: FK de artesao nao bloqueou id inexistente.';
    EXCEPTION WHEN foreign_key_violation THEN
        RAISE NOTICE 'OK teste 2: FOREIGN KEY bloqueou artesao inexistente.';
    END;
END $$;

ROLLBACK;