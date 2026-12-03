-- Testes com capturas de erro via SQLSTATE: nao deixam dados invalidos persistidos.
-- Para demonstrar mensagens nativas ERROR no video, use erro_check_visivel.sql
-- e erro_fk_visivel.sql (e nao este arquivo, que exibe NOTICE).
DO $$
BEGIN
    BEGIN
        INSERT INTO produtos(id_artesao,nome,estoque,descricao,preco)
        VALUES (201,'INVALIDO PRECO',1,'Deve falhar',-10.00);
        RAISE EXCEPTION 'FALHA NO TESTE: preco negativo foi aceito';
    EXCEPTION WHEN check_violation THEN
        RAISE NOTICE 'OK: ck_produtos_preco rejeitou preco negativo';
    END;

    BEGIN
        INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
        VALUES (501,999999,1,20.00);
        RAISE EXCEPTION 'FALHA NO TESTE: produto sem FK foi aceito';
    EXCEPTION WHEN foreign_key_violation THEN
        RAISE NOTICE 'OK: fk_itens_vendidos_produtos rejeitou produto inexistente';
    END;

    BEGIN
        INSERT INTO avaliacoes(id_pedido,nota,texto_avaliacao)
        VALUES (501,4,'Duplicacao proposital');
        RAISE EXCEPTION 'FALHA NO TESTE: avaliacao duplicada foi aceita';
    EXCEPTION WHEN unique_violation THEN
        RAISE NOTICE 'OK: pk_avaliacoes rejeitou segunda avaliacao do pedido';
    END;

    BEGIN
        INSERT INTO enderecos(numerador,id_comprador,bairro,numero,rua,cidade,cep)
        VALUES (1,101,'A',10,'Rua Teste','Recife','50000000');
        RAISE EXCEPTION 'FALHA NO TESTE: numerador duplicado foi aceito';
    EXCEPTION WHEN unique_violation THEN
        RAISE NOTICE 'OK: PK composta de Endereco rejeitou duplicacao';
    END;
END $$;
