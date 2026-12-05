-- AV2 / MODELO REVISTO: verificacao de regras do dominio e sobreposicao.
-- Excecoes devem indicar exatamente a constraint prevista.
BEGIN;
DO $$
DECLARE regra TEXT;
BEGIN
  BEGIN
    INSERT INTO pedidos(id_comprador,status,valor_total,rua,numero,bairro,cidade,cep)
    VALUES(101,'DESCONHECIDO',1,'Rua Teste',10,'Bairro Teste','Recife','50000000');
    RAISE EXCEPTION 'FALHA: status desconhecido foi aceito';
  EXCEPTION WHEN check_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'ck_pedidos_status' THEN RAISE EXCEPTION 'CHECK inesperado: %',regra; END IF;
    RAISE NOTICE 'OK: ck_pedidos_status impediu status invalido.';
  END;
  BEGIN
    INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
    VALUES(1301,1003,0,12.00);
    RAISE EXCEPTION 'FALHA: quantidade zero foi aceita';
  EXCEPTION WHEN check_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'ck_itens_vendidos_quantidade' THEN RAISE EXCEPTION 'CHECK inesperado: %',regra; END IF;
    RAISE NOTICE 'OK: ck_itens_vendidos_quantidade impediu quantidade zero.';
  END;
  BEGIN
    INSERT INTO usuarios(nome,email,senha)
    VALUES('Duplicado','comprador01@example.test','HASH_FICTICIO_DEMO');
    RAISE EXCEPTION 'FALHA: email duplicado foi aceito';
  EXCEPTION WHEN unique_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'uq_usuarios_email' THEN RAISE EXCEPTION 'UNIQUE inesperada: %',regra; END IF;
    RAISE NOTICE 'OK: uq_usuarios_email impediu email duplicado.';
  END;
  IF NOT EXISTS (SELECT 1 FROM compradores c JOIN artesaos a
                 ON a.id_usuario=c.id_usuario WHERE c.id_usuario=201) THEN
    RAISE EXCEPTION 'FALHA: especializacao sobreposta nao demonstrada.';
  END IF;
  RAISE NOTICE 'OK: Usuario 201 possui os papeis comprador e artesao.';
END $$;
ROLLBACK;
