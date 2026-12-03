-- PI4-244 | Falha INTENCIONAL para exibir o ERROR nativo do PostgreSQL.
-- Execute SOMENTE no banco de demonstracao ja povoado.
-- O artesao 999999 nao existe: a insercao sera recusada por FOREIGN KEY.
-- erro_fk_visivel.sql (erro nativo visivel no psql para demonstracao)
INSERT INTO public.pedidos (
    status, valor_total, rua, numero, bairro, cidade, cep, id_comprador, id_artesao, id_endereco
) VALUES (
    'PENDENTE', 50.00, 'Rua Teste', 1, 'Bairro', 'Recife', '50000000', 101, 999999, 601
);