-- DML: minimo de tres registros por entidade e coerencia entre pedido e itens.
DO $$
DECLARE
    tabela TEXT;
    qtd INTEGER;
    conflitos INTEGER;
BEGIN
    FOREACH tabela IN ARRAY ARRAY[
       'compradores','artesaos','administradores','enderecos',
       'produtos','pedidos','itens_vendidos','avaliacoes'
    ] LOOP
       EXECUTE format('SELECT COUNT(*) FROM public.%I',tabela) INTO qtd;
       IF qtd < 3 THEN
          RAISE EXCEPTION 'Tabela % contem apenas % registros; minimo exigido e 3',tabela,qtd;
       END IF;
       RAISE NOTICE 'OK: % com % registros',tabela,qtd;
    END LOOP;

    SELECT COUNT(*) INTO conflitos FROM (
       SELECT p.id
         FROM pedidos p LEFT JOIN itens_vendidos iv ON iv.id_pedido=p.id
        GROUP BY p.id,p.valor_total
       HAVING COALESCE(SUM(iv.quantidade*iv.valor_unitario),0) <> p.valor_total
    ) x;
    IF conflitos <> 0 THEN RAISE EXCEPTION '% pedidos com total incorreto',conflitos; END IF;

    SELECT COUNT(*) INTO conflitos
      FROM itens_vendidos iv
      JOIN pedidos pe ON pe.id=iv.id_pedido
      JOIN produtos pr ON pr.id=iv.id_produto
     WHERE pe.id_artesao <> pr.id_artesao;
    IF conflitos <> 0 THEN RAISE EXCEPTION '% itens pertencem a outro artesao',conflitos; END IF;

    SELECT COUNT(*) INTO conflitos
      FROM avaliacoes a JOIN pedidos p ON p.id=a.id_pedido
     WHERE p.status<>4;
    IF conflitos <> 0 THEN
       RAISE EXCEPTION '% avaliacoes referem-se a pedidos nao entregues',conflitos;
    END IF;

    RAISE NOTICE 'OK: totais dos pedidos, artesao dos itens e avaliacoes de entregas conferidos.';
END $$;

SELECT 'compradores' AS tabela, COUNT(*) AS registros FROM compradores
UNION ALL SELECT 'artesaos',COUNT(*) FROM artesaos
UNION ALL SELECT 'administradores',COUNT(*) FROM administradores
UNION ALL SELECT 'enderecos',COUNT(*) FROM enderecos
UNION ALL SELECT 'produtos',COUNT(*) FROM produtos
UNION ALL SELECT 'pedidos',COUNT(*) FROM pedidos
UNION ALL SELECT 'itens_vendidos',COUNT(*) FROM itens_vendidos
UNION ALL SELECT 'avaliacoes',COUNT(*) FROM avaliacoes
ORDER BY tabela;

-- Consulta de demonstração: pedido + comprador + artesao + itens + produtos.
SELECT p.id AS pedido, c.nome AS comprador, a.nome AS artesao,
       pr.nome AS produto, iv.quantidade,iv.valor_unitario,
       iv.quantidade*iv.valor_unitario AS subtotal
  FROM pedidos p
  JOIN compradores c ON c.id=p.id_comprador
  JOIN artesaos a ON a.id=p.id_artesao
  JOIN itens_vendidos iv ON iv.id_pedido=p.id
  JOIN produtos pr ON pr.id=iv.id_produto
 ORDER BY p.id, pr.id;
