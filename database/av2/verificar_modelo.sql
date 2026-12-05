-- AV2 / MODELO REVISTO: validacao das nove tabelas, PKs, FKs e tipos.
-- Somente leitura; executar apos ddl.sql.
DO $$
DECLARE
    v_total INT;
    v_count INT;
    v_def TEXT;
    item RECORD;
BEGIN
    SELECT COUNT(*) INTO v_total FROM information_schema.tables
    WHERE table_schema='public' AND table_type='BASE TABLE';
    IF v_total <> 9 THEN
        RAISE EXCEPTION 'Esperadas exatamente 9 tabelas no schema public; encontradas %.', v_total;
    END IF;
    FOR item IN SELECT * FROM (VALUES
        ('usuarios','PRIMARY KEY (id)'),
        ('compradores','PRIMARY KEY (id_usuario)'),
        ('artesaos','PRIMARY KEY (id_usuario)'),
        ('administradores','PRIMARY KEY (id_usuario)'),
        ('enderecos','PRIMARY KEY (id_comprador, numerador)'),
        ('produtos','PRIMARY KEY (id)'),
        ('pedidos','PRIMARY KEY (id)'),
        ('itens_vendidos','PRIMARY KEY (id_item_vendido)'),
        ('avaliacoes','PRIMARY KEY (id)')
    ) AS t(tabela,definicao) LOOP
        SELECT pg_get_constraintdef(c.oid) INTO v_def
        FROM pg_constraint c
        JOIN pg_class cl ON cl.oid=c.conrelid
        JOIN pg_namespace n ON n.oid=cl.relnamespace
        WHERE n.nspname='public' AND cl.relname=item.tabela AND c.contype='p';
        IF v_def IS DISTINCT FROM item.definicao THEN
            RAISE EXCEPTION 'PK de % deveria ser %, encontrado %',item.tabela,item.definicao,v_def;
        END IF;
    END LOOP;
    SELECT COUNT(*) INTO v_count FROM pg_constraint c
    JOIN pg_namespace n ON n.oid=c.connamespace
    WHERE n.nspname='public' AND c.contype='f';
    IF v_count <> 9 THEN
        RAISE EXCEPTION 'Esperadas 9 FKs, encontradas %',v_count;
    END IF;
    FOR item IN SELECT nome FROM (VALUES
       ('fk_compradores_usuarios'),('fk_artesaos_usuarios'),
       ('fk_administradores_usuarios'),('fk_enderecos_compradores'),
       ('fk_produtos_artesaos'),('fk_pedidos_compradores'),
       ('fk_itens_vendidos_pedidos'),('fk_itens_vendidos_produtos'),
       ('fk_avaliacoes_pedidos')
    ) AS t(nome) LOOP
       IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname=item.nome AND contype='f') THEN
          RAISE EXCEPTION 'FK esperada ausente: %',item.nome;
       END IF;
    END LOOP;
    FOR item IN SELECT nome FROM (VALUES
        ('uq_usuarios_email'),('uq_itens_vendidos_pedido_produto'),('uq_avaliacoes_pedido')
    ) AS t(nome) LOOP
       IF NOT EXISTS (SELECT 1 FROM pg_constraint WHERE conname=item.nome AND contype='u') THEN
           RAISE EXCEPTION 'UNIQUE esperada ausente: %',item.nome;
       END IF;
    END LOOP;
    IF EXISTS (SELECT 1 FROM information_schema.columns
              WHERE table_schema='public' AND table_name='pedidos' AND column_name='id_artesao') THEN
        RAISE EXCEPTION 'Pedido nao deve ter FK direta para Artesao.';
    END IF;
    IF EXISTS (SELECT 1 FROM information_schema.columns
        WHERE table_schema='public' AND (
             (table_name='usuarios' AND column_name IN ('ativo','data_cadastro'))
             OR (table_name='administradores' AND column_name='nivel_acesso')
             OR (table_name='avaliacoes' AND column_name='data')) ) THEN
        RAISE EXCEPTION 'Atributo extra divergente do modelo logico revisado.';
    END IF;
    IF NOT EXISTS (SELECT 1 FROM information_schema.columns WHERE
        table_schema='public' AND table_name='pedidos' AND column_name='status'
        AND data_type='character varying' AND character_maximum_length=30) THEN
        RAISE EXCEPTION 'pedidos.status precisa ser VARCHAR(30).';
    END IF;
    RAISE NOTICE 'OK: 9 tabelas, 9 PKs, 9 FKs, 3 UNIQUEs, endereco composto, identificador proprio de item e especializacoes.';
END $$;
SELECT c.contype AS tipo, COUNT(*) AS quantidade
FROM pg_constraint c JOIN pg_namespace n ON n.oid=c.connamespace
WHERE n.nspname='public' AND c.contype IN ('p','f','u','c')
GROUP BY c.contype ORDER BY c.contype;
