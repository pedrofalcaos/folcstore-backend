-- Conferencia do modelo fisico: exatamente as 8 entidades do modelo logico entregue.
DO $$
DECLARE
    v_tabelas INT;
BEGIN
    SELECT COUNT(*)
      INTO v_tabelas
      FROM information_schema.tables
     WHERE table_schema = 'public'
       AND table_type = 'BASE TABLE'
       AND table_name IN (
           'compradores', 'enderecos', 'artesaos', 'administradores',
           'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
       );

    IF v_tabelas <> 8 THEN
        RAISE EXCEPTION 'Esperadas 8 tabelas do modelo BRMW, encontradas %.', v_tabelas;
    END IF;

    RAISE NOTICE 'OK: 8 tabelas do modelo BRMW encontradas.';
END $$;

SELECT contype AS tipo, COUNT(*) AS quantidade
  FROM pg_constraint c
  JOIN pg_class t ON t.oid = c.conrelid
  JOIN pg_namespace n ON n.oid = t.relnamespace
 WHERE n.nspname = 'public'
   AND t.relname IN (
       'compradores', 'enderecos', 'artesaos', 'administradores',
       'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
   )
 GROUP BY contype
 ORDER BY contype;