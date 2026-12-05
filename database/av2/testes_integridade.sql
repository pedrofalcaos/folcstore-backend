-- AV2 / MODELO REVISTO: erros esperados validados por nome de constraint.
-- Nenhuma mudanca permanente: tudo transacionado com ROLLBACK.
BEGIN;
DO $$
DECLARE regra TEXT;
BEGIN
  BEGIN
    INSERT INTO produtos(nome,descricao,estoque,preco,id_artesao)
    VALUES('Preco invalido','Teste',1,-10,201);
    RAISE EXCEPTION 'FALHA: produto negativo aceito';
  EXCEPTION WHEN check_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'ck_produtos_preco' THEN RAISE EXCEPTION 'CHECK inesperado: %',regra; END IF;
    RAISE NOTICE 'OK: ck_produtos_preco rejeitou preco negativo.';
  END;
  BEGIN
    INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
    VALUES(1301,999999,1,20);
    RAISE EXCEPTION 'FALHA: produto inexistente aceito';
  EXCEPTION WHEN foreign_key_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'fk_itens_vendidos_produtos' THEN RAISE EXCEPTION 'FK inesperada: %',regra; END IF;
    RAISE NOTICE 'OK: fk_itens_vendidos_produtos rejeitou produto inexistente.';
  END;
  BEGIN
    INSERT INTO avaliacoes(id_pedido,nota,texto_avaliacao) VALUES(1301,4,'duplicada');
    RAISE EXCEPTION 'FALHA: segunda avaliacao aceita';
  EXCEPTION WHEN unique_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'uq_avaliacoes_pedido' THEN RAISE EXCEPTION 'UNIQUE inesperada: %',regra; END IF;
    RAISE NOTICE 'OK: uq_avaliacoes_pedido impediu segunda avaliacao.';
  END;
  BEGIN
    INSERT INTO enderecos(id_comprador,numerador,rua,numero,bairro,cidade,cep)
    VALUES(101,1,'Rua duplicada',40,'Bairro','Recife','50000000');
    RAISE EXCEPTION 'FALHA: par de enderecos duplicado aceito';
  EXCEPTION WHEN unique_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'pk_enderecos' THEN RAISE EXCEPTION 'PK inesperada: %',regra; END IF;
    RAISE NOTICE 'OK: pk_enderecos impediu (id_comprador,numerador) duplicado.';
  END;
  BEGIN
    INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario)
    VALUES(1301,1001,1,89.90);
    RAISE EXCEPTION 'FALHA: par pedido/produto duplicado aceito';
  EXCEPTION WHEN unique_violation THEN
    GET STACKED DIAGNOSTICS regra=CONSTRAINT_NAME;
    IF regra <> 'uq_itens_vendidos_pedido_produto' THEN RAISE EXCEPTION 'UNIQUE inesperada: %',regra; END IF;
    RAISE NOTICE 'OK: uq_itens_vendidos_pedido_produto rejeitou par duplicado.';
  END;
END $$;
ROLLBACK;
