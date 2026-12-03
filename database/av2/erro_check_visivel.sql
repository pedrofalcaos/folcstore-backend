-- erro_check_visivel.sql (erro nativo visivel no psql para demonstracao)
INSERT INTO public.produtos (nome, descricao, estoque, preco, id_artesao)
VALUES ('Teste erro CHECK', 'Preco invalido', 1, -10.00, 201);