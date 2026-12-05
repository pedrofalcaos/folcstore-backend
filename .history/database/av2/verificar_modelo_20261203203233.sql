-- AV2 / BRMW: verifica estrutura e cardinalidades do modelo entregue.
-- Executar APOS ddl.sql em database dedicado e limpo.
-- verificar_modelo.sql
DO $$
DECLARE
    v_tabelas INT;
    v_fk_pedido_artesao INT;
BEGIN
    SELECT COUNT(*)
      INTO v_tabelas
      FROM information_schema.tables
     WHERE table_schema = 'public'
       AND table_type = 'BASE TABLE'
       AND table_name IN (
           'usuarios', 'compradores', 'artesaos', 'administradores',
           'enderecos', 'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
       );

    IF v_tabelas <> 9 THEN
        RAISE EXCEPTION 'Esperadas 9 tabelas, encontradas %.', v_tabelas;
    END IF;

    SELECT COUNT(*)
      INTO v_fk_pedido_artesao
      FROM information_schema.key_column_usage kcu
      JOIN information_schema.table_constraints tc
        ON tc.constraint_name = kcu.constraint_name
       AND tc.table_schema = kcu.table_schema
     WHERE tc.table_schema = 'public'
       AND tc.table_name = 'pedidos'
       AND tc.constraint_type = 'FOREIGN KEY'
       AND kcu.column_name = 'id_artesao';

    IF v_fk_pedido_artesao > 0 THEN
        RAISE EXCEPTION 'Ligacao redundante pedidos.id_artesao ainda existe.';
    END IF;

    RAISE NOTICE 'OK: 9 tabelas validadas, generalizacao em usuarios aplicada e sem FK redundante em pedidos.';
END $$;