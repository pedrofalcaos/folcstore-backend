-- Conferencia do modelo fisico: exatamente as 8 entidades do modelo logico entregue.
DO $$
DECLARE
    qtd INTEGER;
    pk_endereco TEXT;
    pk_itens TEXT;
    pk_avaliacao TEXT;
BEGIN
    SELECT COUNT(*) INTO qtd
      FROM information_schema.tables
     WHERE table_schema='public' AND table_type='BASE TABLE';
    IF qtd <> 8 THEN
        RAISE EXCEPTION 'Esperadas exatamente 8 tabelas em public; encontradas %',qtd;
    END IF;

    SELECT COUNT(*) INTO qtd
      FROM information_schema.tables
     WHERE table_schema='public' AND table_type='BASE TABLE'
       AND table_name IN ('compradores','artesaos','administradores','enderecos',
                          'produtos','pedidos','itens_vendidos','avaliacoes');
    IF qtd <> 8 THEN RAISE EXCEPTION 'Falta uma das 8 tabelas do modelo entregue'; END IF;

    SELECT pg_get_constraintdef(oid) INTO pk_endereco
      FROM pg_constraint
     WHERE conrelid='public.enderecos'::regclass AND contype='p';
    IF pk_endereco <> 'PRIMARY KEY (id_comprador, numerador)' THEN
        RAISE EXCEPTION 'PK de Endereco divergente: %',pk_endereco;
    END IF;

    SELECT pg_get_constraintdef(oid) INTO pk_itens
      FROM pg_constraint
     WHERE conrelid='public.itens_vendidos'::regclass AND contype='p';
    IF pk_itens <> 'PRIMARY KEY (id_pedido, id_produto)' THEN
        RAISE EXCEPTION 'PK de ItensVendidos divergente: %',pk_itens;
    END IF;

    SELECT pg_get_constraintdef(oid) INTO pk_avaliacao
      FROM pg_constraint
     WHERE conrelid='public.avaliacoes'::regclass AND contype='p';
    IF pk_avaliacao <> 'PRIMARY KEY (id_pedido)' THEN
        RAISE EXCEPTION 'Avaliacao deve ter PK em id_pedido: %',pk_avaliacao;
    END IF;

    RAISE NOTICE 'OK: 8 tabelas e as 3 PKs especiais conformes aos PDFs entregues.';
END $$;

SELECT c.contype AS tipo, COUNT(*) AS quantidade
  FROM pg_constraint c
 WHERE c.connamespace='public'::regnamespace
   AND c.conrelid IN (
       'public.compradores'::regclass, 'public.artesaos'::regclass,
       'public.administradores'::regclass, 'public.enderecos'::regclass,
       'public.produtos'::regclass, 'public.pedidos'::regclass,
       'public.itens_vendidos'::regclass, 'public.avaliacoes'::regclass
   )
 GROUP BY c.contype ORDER BY c.contype;
-- p=PK, f=FK, u=UNIQUE e c=CHECK (algumas versoes contam NOT NULL em c).
