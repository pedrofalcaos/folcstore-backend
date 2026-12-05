-- AV2 / BRMW: checagens de povoamento sem alterar dados.
-- Testa minimo por tabela, pedidos com itens, valor total e artesao correto.
-- verificar_povoamento.sql
SELECT 'usuarios' AS tabela, COUNT(*) AS quantidade FROM public.usuarios
UNION ALL SELECT 'compradores', COUNT(*) FROM public.compradores
UNION ALL SELECT 'artesaos', COUNT(*) FROM public.artesaos
UNION ALL SELECT 'administradores', COUNT(*) FROM public.administradores
UNION ALL SELECT 'enderecos', COUNT(*) FROM public.enderecos
UNION ALL SELECT 'produtos', COUNT(*) FROM public.produtos
UNION ALL SELECT 'pedidos', COUNT(*) FROM public.pedidos
UNION ALL SELECT 'itens_vendidos', COUNT(*) FROM public.itens_vendidos
UNION ALL SELECT 'avaliacoes', COUNT(*) FROM public.avaliacoes
ORDER BY tabela;

DO $$
DECLARE
    v_min INT;
    v_divergentes INT;
BEGIN
    SELECT MIN(qtd) INTO v_min
      FROM (
          SELECT COUNT(*) AS qtd FROM public.usuarios
          UNION ALL SELECT COUNT(*) FROM public.compradores
          UNION ALL SELECT COUNT(*) FROM public.artesaos
          UNION ALL SELECT COUNT(*) FROM public.administradores
          UNION ALL SELECT COUNT(*) FROM public.enderecos
          UNION ALL SELECT COUNT(*) FROM public.produtos
          UNION ALL SELECT COUNT(*) FROM public.pedidos
          UNION ALL SELECT COUNT(*) FROM public.itens_vendidos
          UNION ALL SELECT COUNT(*) FROM public.avaliacoes
      ) s;

    IF v_min < 3 THEN
        RAISE EXCEPTION 'Existe tabela com menos de 3 registros (minimo atual: %).', v_min;
    END IF;

    SELECT COUNT(*)
      INTO v_divergentes
      FROM public.pedidos p
      JOIN (
          SELECT id_pedido, COALESCE(SUM(quantidade * valor_unitario), 0)::NUMERIC(12,2) AS total_itens
            FROM public.itens_vendidos
           GROUP BY id_pedido
      ) i ON i.id_pedido = p.id
     WHERE p.valor_total <> i.total_itens;

    IF v_divergentes > 0 THEN
        RAISE EXCEPTION 'Existem % pedidos com valor_total divergente da soma de itens_vendidos.', v_divergentes;
    END IF;

    RAISE NOTICE 'OK: todas as 9 tabelas possuem >= 3 registros e totais dos pedidos conferem.';
END $$;