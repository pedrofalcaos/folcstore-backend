-- Testes negativos com ROLLBACK: validam limites sem alterar o seed.
BEGIN;
DO $$
BEGIN
    BEGIN
       INSERT INTO pedidos(id_artesao,id_comprador,status,valor_total,numero,rua,bairro,cep,cidade)
       VALUES (201,101,99,1.00,10,'Rua Teste','Bairro Teste','50000000','Recife');
       RAISE EXCEPTION 'FALHA: status 99 deveria ter sido rejeitado';
    EXCEPTION WHEN check_violation THEN
       RAISE NOTICE 'OK: ck_pedidos_status bloqueou status fora do dominio';
    END;
    BEGIN
       INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
       VALUES (501,1003,0,12.00);
       RAISE EXCEPTION 'FALHA: quantidade 0 deveria ter sido rejeitada';
    EXCEPTION WHEN check_violation THEN
       RAISE NOTICE 'OK: quantidade deve ser maior que zero';
    END;
    BEGIN
       INSERT INTO compradores(nome,email,senha)
       VALUES ('Duplicado','compradora101@example.test','HASH_FICTICIO');
       RAISE EXCEPTION 'FALHA: email duplicado deveria ter sido rejeitado';
    EXCEPTION WHEN unique_violation THEN
       RAISE NOTICE 'OK: UNIQUE do email de comprador bloqueou duplicacao';
    END;
END $$;
ROLLBACK;
