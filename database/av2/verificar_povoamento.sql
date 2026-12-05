-- AV2 / MODELO REVISTO: auditoria do seed sem alterar dados.
SELECT 'usuarios' AS tabela, COUNT(*) AS quantidade FROM usuarios
UNION ALL SELECT 'compradores',COUNT(*) FROM compradores
UNION ALL SELECT 'artesaos',COUNT(*) FROM artesaos
UNION ALL SELECT 'administradores',COUNT(*) FROM administradores
UNION ALL SELECT 'enderecos',COUNT(*) FROM enderecos
UNION ALL SELECT 'produtos',COUNT(*) FROM produtos
UNION ALL SELECT 'pedidos',COUNT(*) FROM pedidos
UNION ALL SELECT 'itens_vendidos',COUNT(*) FROM itens_vendidos
UNION ALL SELECT 'avaliacoes',COUNT(*) FROM avaliacoes ORDER BY tabela;
DO $$
DECLARE
  v_min INTEGER;
  v_total INTEGER;
  v_faltando INTEGER;
  v_divergencia INTEGER;
BEGIN
  SELECT MIN(qtd),SUM(qtd) INTO v_min,v_total FROM (
      SELECT COUNT(*) qtd FROM usuarios UNION ALL SELECT COUNT(*) FROM compradores
      UNION ALL SELECT COUNT(*) FROM artesaos UNION ALL SELECT COUNT(*) FROM administradores
      UNION ALL SELECT COUNT(*) FROM enderecos UNION ALL SELECT COUNT(*) FROM produtos
      UNION ALL SELECT COUNT(*) FROM pedidos UNION ALL SELECT COUNT(*) FROM itens_vendidos
      UNION ALL SELECT COUNT(*) FROM avaliacoes
  ) t;
  IF v_min < 3 OR v_total <> 54 THEN
    RAISE EXCEPTION 'Esperados 54 registros, pelo menos 3/tabela. Total %, minimo %',v_total,v_min;
  END IF;
  SELECT COUNT(*) INTO v_faltando FROM pedidos p
    WHERE NOT EXISTS (SELECT 1 FROM itens_vendidos i WHERE i.id_pedido=p.id);
  IF v_faltando <> 0 THEN
    RAISE EXCEPTION '% pedidos nao possuem itens.',v_faltando;
  END IF;
  SELECT COUNT(*) INTO v_divergencia FROM pedidos p
  WHERE p.valor_total <> COALESCE((SELECT SUM(i.quantidade*i.valor_unitario)
      FROM itens_vendidos i WHERE i.id_pedido=p.id),0);
  IF v_divergencia <> 0 THEN
    RAISE EXCEPTION '% pedidos com valor_total divergente.',v_divergencia;
  END IF;
  IF NOT EXISTS (SELECT 1 FROM compradores c
                 JOIN artesaos a ON a.id_usuario=c.id_usuario WHERE c.id_usuario=201) THEN
    RAISE EXCEPTION 'Falta usuario 201 com sobreposicao comprador/artesao.';
  END IF;
  SELECT COUNT(*) INTO v_faltando FROM usuarios u WHERE NOT EXISTS
     (SELECT 1 FROM compradores c WHERE c.id_usuario=u.id)
     AND NOT EXISTS (SELECT 1 FROM artesaos a WHERE a.id_usuario=u.id)
     AND NOT EXISTS (SELECT 1 FROM administradores d WHERE d.id_usuario=u.id);
  IF v_faltando <> 0 THEN
    RAISE EXCEPTION '% usuarios nao participam de especializacao.',v_faltando;
  END IF;
  RAISE NOTICE 'OK: 54 registros, 9 tabelas; pedidos com itens, valores corretos e Usuario 201 comprador e artesao.';
END $$;
SELECT p.id AS pedido,u.nome AS comprador,pr.nome AS produto,
       ua.nome AS artesao, i.quantidade, i.valor_unitario,
       (i.quantidade * i.valor_unitario)::NUMERIC(12,2) AS subtotal
FROM pedidos p JOIN compradores c ON c.id_usuario=p.id_comprador
JOIN usuarios u ON u.id=c.id_usuario
JOIN itens_vendidos i ON i.id_pedido=p.id
JOIN produtos pr ON pr.id=i.id_produto
JOIN artesaos a ON a.id_usuario=pr.id_artesao
JOIN usuarios ua ON ua.id=a.id_usuario ORDER BY p.id,i.id_item_vendido;
