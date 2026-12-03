-- FOLCSTORE AV2 - dados integralmente ficticios para o modelo de 8 tabelas.
-- Rodar SOMENTE apos ddl.sql em banco vazio. Os valores de senha sao placeholders,
-- nao hashes de autenticacao validos; nao utilizar os dados em producao.

BEGIN;

SET LOCAL search_path TO public;

DO $guard$
DECLARE
    tabela TEXT;
    tem_dados BOOLEAN;
BEGIN
    FOREACH tabela IN ARRAY ARRAY[
        'compradores', 'enderecos', 'artesaos', 'administradores',
        'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
    ] LOOP
        EXECUTE format('SELECT EXISTS(SELECT 1 FROM public.%I)', tabela) INTO tem_dados;
        IF tem_dados THEN
            RAISE EXCEPTION 'A tabela % ja contem dados: povoamento bloqueado sem alterar o banco.', tabela;
        END IF;
    END LOOP;
END
$guard$;

-- 1. Compradores
INSERT INTO compradores (id, nome, email, senha) VALUES
    (101, 'Pessoa Ficticia Compradora 101', 'comprador01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN'),
    (102, 'Pessoa Ficticia Comprador 102', 'comprador02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN'),
    (103, 'Pessoa Ficticia Comprador 103', 'comprador03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN'),
    (104, 'Pessoa Ficticia Comprador 104', 'comprador04@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN');

-- 2. Enderecos
INSERT INTO enderecos (numerador, id_comprador, rua, numero, bairro, cidade, cep, complemento) VALUES
    (601, 101, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', 'Predio de demonstracao'),
    (602, 102, 'Travessa Imaginaria do Mercado', 25, 'Bairro Exemplo 2', 'Olinda', '53000000', NULL),
    (603, 103, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', 'Casa ficticia'),
    (604, 101, 'Rua Cenario do Artesanato', 50, 'Bairro Exemplo 4', 'Recife', '51000000', 'Endereco adicional de teste');

-- 3. Artesaos
INSERT INTO artesaos (id, nome, email, senha, biografia) VALUES
    (201, 'Atelie Barro Inventado', 'artesao01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', 'Producao manual em argila e ceramica decorativa.'),
    (202, 'Oficina Trama Ficticia', 'artesao02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', 'Trancado manual de fibras e palha natural.'),
    (203, 'Tear do Horizonte Imaginario', 'artesao03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', 'Tecelagem manual em algodao para casa e decoracao.'),
    (204, 'Oficina Semente do Sertao', 'artesao04@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', 'Entalhe em madeira, sementes e pirogravura artesanal.');

-- 4. Administradores
INSERT INTO administradores (id, nome, email, senha) VALUES
    (301, 'Pessoa Ficticia Administracao 301', 'admin01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN'),
    (302, 'Pessoa Ficticia Administracao 302', 'admin02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN'),
    (303, 'Pessoa Ficticia Administracao 303', 'admin03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN');

-- 5. Produtos
INSERT INTO produtos (id, nome, descricao, estoque, preco, id_artesao) VALUES
    (1001, 'Vaso de barro pintado', 'Vaso artesanal com pintura geometrica.', 8, 89.90, 201),
    (1002, 'Moringa de barro decorativa', 'Moringa ceramica modelada manualmente.', 3, 149.90, 201),
    (1003, 'Prato decorativo de argila', 'Prato ornamental com acabamento artesanal.', 5, 68.50, 201),
    (1004, 'Bolsa de palha trancada', 'Bolsa de mao feita com palha natural.', 12, 68.00, 202),
    (1005, 'Porta-copos de palha', 'Conjunto de porta-copos trancados a mao.', 20, 32.50, 202),
    (1006, 'Tapete de tear manual', 'Tapete decorativo confeccionado em tear.', 4, 129.00, 203),
    (1007, 'Manta de algodao tecida', 'Manta de algodao com textura artesanal.', 6, 185.00, 203),
    (1008, 'Colar de sementes', 'Colar ornamental feito com sementes secas.', 8, 45.00, 204),
    (1009, 'Brincos de madeira entalhada', 'Par de brincos de madeira com acabamento manual.', 9, 55.00, 204);

-- 6. Pedidos
INSERT INTO pedidos (id, data, status, valor_total, rua, numero, bairro, cidade, cep, complemento, id_comprador, id_artesao, id_endereco) VALUES
    (1301, '2026-09-15 10:00:00-03', 'ENTREGUE', 239.80, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', 'Predio de demonstracao', 101, 201, 601),
    (1302, '2026-10-05 10:00:00-03', 'ENVIADO', 197.00, 'Travessa Imaginaria do Mercado', 25, 'Bairro Exemplo 2', 'Olinda', '53000000', NULL, 102, 202, 602),
    (1303, '2026-10-22 10:00:00-03', 'CONFIRMADO', 129.00, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', 'Casa ficticia', 103, 203, 603),
    (1304, '2026-11-01 10:00:00-03', 'EM_PREPARACAO', 100.00, 'Rua Cenario do Artesanato', 50, 'Bairro Exemplo 4', 'Recife', '51000000', 'Endereco adicional de teste', 101, 204, 604),
    (1305, '2026-11-07 10:00:00-03', 'PENDENTE', 68.50, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', NULL, 102, 201, 601),
    (1306, '2026-11-10 10:00:00-03', 'CANCELADO', 45.00, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', NULL, 103, 204, 603);

-- 7. Itens vendidos
INSERT INTO itens_vendidos (id_pedido, id_produto, quantidade, valor_unitario) VALUES
    (1301, 1001, 1, 89.90),
    (1301, 1002, 1, 149.90),
    (1302, 1004, 2, 68.50),
    (1302, 1005, 2, 30.00),
    (1303, 1006, 1, 129.00),
    (1304, 1008, 1, 45.00),
    (1304, 1009, 1, 55.00),
    (1305, 1003, 1, 68.50),
    (1306, 1008, 1, 45.00);

-- 8. Avaliacoes (1:1 opcional a partir de Pedido no modelo conceitual BRMW)
INSERT INTO avaliacoes (id, nota, texto_avaliacao, data, id_pedido) VALUES
    (1501, 5, 'Bom acabamento para uma peca artesanal ficticia.', '2026-09-25 09:00:00-03', 1301),
    (1502, 4, 'Entrega dentro do prazo previsto.', '2026-10-12 09:30:00-03', 1302),
    (1503, 5, 'Qualidade adequada ao pedido.', '2026-10-28 10:00:00-03', 1303);

-- Ajuste das sequencias IDENTITY
SELECT setval(pg_get_serial_sequence('public.compradores', 'id'), (SELECT MAX(id) FROM public.compradores), true);
SELECT setval(pg_get_serial_sequence('public.enderecos', 'numerador'), (SELECT MAX(numerador) FROM public.enderecos), true);
SELECT setval(pg_get_serial_sequence('public.artesaos', 'id'), (SELECT MAX(id) FROM public.artesaos), true);
SELECT setval(pg_get_serial_sequence('public.administradores', 'id'), (SELECT MAX(id) FROM public.administradores), true);
SELECT setval(pg_get_serial_sequence('public.produtos', 'id'), (SELECT MAX(id) FROM public.produtos), true);
SELECT setval(pg_get_serial_sequence('public.pedidos', 'id'), (SELECT MAX(id) FROM public.pedidos), true);
SELECT setval(pg_get_serial_sequence('public.avaliacoes', 'id'), (SELECT MAX(id) FROM public.avaliacoes), true);

COMMIT;