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
        'usuarios', 'compradores', 'artesaos', 'administradores',
        'enderecos', 'produtos', 'pedidos', 'itens_vendidos', 'avaliacoes'
    ] LOOP
        EXECUTE format('SELECT EXISTS(SELECT 1 FROM public.%I)', tabela) INTO tem_dados;
        IF tem_dados THEN
            RAISE EXCEPTION 'A tabela % ja contem dados: povoamento bloqueado sem alterar o banco.', tabela;
        END IF;
    END LOOP;
END
$guard$;

-- 1. Usuarios (superclasse)
INSERT INTO usuarios (id, nome, email, senha, ativo, data_cadastro) VALUES
    (101, 'Pessoa Ficticia Compradora 101', 'comprador01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (102, 'Pessoa Ficticia Comprador 102', 'comprador02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (103, 'Pessoa Ficticia Comprador 103', 'comprador03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (104, 'Pessoa Ficticia Comprador 104', 'comprador04@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (201, 'Atelie Barro Inventado', 'artesao01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (202, 'Oficina Trama Ficticia', 'artesao02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (203, 'Tear do Horizonte Imaginario', 'artesao03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (204, 'Oficina Semente do Sertao', 'artesao04@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (301, 'Pessoa Ficticia Administracao 301', 'admin01@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (302, 'Pessoa Ficticia Administracao 302', 'admin02@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03'),
    (303, 'Pessoa Ficticia Administracao 303', 'admin03@example.test', 'HASH_DEMO_NAO_UTILIZAR_EM_LOGIN', TRUE, '2026-09-01 09:00:00-03');

-- 2. Especializacoes
INSERT INTO compradores (id_usuario) VALUES
    (101), (102), (103), (104);

INSERT INTO artesaos (id_usuario, biografia) VALUES
    (201, 'Producao manual em argila e ceramica decorativa.'),
    (202, 'Trancado manual de fibras e palha natural.'),
    (203, 'Tecelagem manual em algodao para casa e decoracao.'),
    (204, 'Entalhe em madeira e sementes artesanais.');

INSERT INTO administradores (id_usuario, nivel_acesso) VALUES
    (301, 'OPERACIONAL'),
    (302, 'SUPERVISOR'),
    (303, 'GERAL');

-- 3. Enderecos
INSERT INTO enderecos (numerador, id_comprador, rua, numero, bairro, cidade, cep, complemento) VALUES
    (601, 101, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', 'Predio de demonstracao'),
    (602, 102, 'Travessa Imaginaria do Mercado', 25, 'Bairro Exemplo 2', 'Olinda', '53000000', NULL),
    (603, 103, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', 'Casa ficticia'),
    (604, 101, 'Rua Cenario do Artesanato', 50, 'Bairro Exemplo 4', 'Recife', '51000000', 'Endereco adicional de teste');

-- 4. Produtos (vinculo com artesao ocorre aqui)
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

-- 5. Pedidos (sem coluna redundante id_artesao)
INSERT INTO pedidos (id, data, status, valor_total, rua, numero, bairro, cidade, cep, complemento, id_comprador, id_endereco) VALUES
    (1301, '2026-09-15 10:00:00-03', 'ENTREGUE', 239.80, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', 'Predio de demonstracao', 101, 601),
    (1302, '2026-10-05 10:00:00-03', 'ENVIADO', 196.00, 'Travessa Imaginaria do Mercado', 25, 'Bairro Exemplo 2', 'Olinda', '53000000', NULL, 102, 602),
    (1303, '2026-10-22 10:00:00-03', 'CONFIRMADO', 129.00, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', 'Casa ficticia', 103, 603),
    (1304, '2026-11-01 10:00:00-03', 'EM_PREPARACAO', 100.00, 'Rua Cenario do Artesanato', 50, 'Bairro Exemplo 4', 'Recife', '51000000', 'Endereco adicional de teste', 101, 604),
    (1305, '2026-11-07 10:00:00-03', 'PENDENTE', 68.50, 'Rua Ficticia das Artes', 10, 'Bairro Exemplo 1', 'Recife', '50000000', NULL, 102, 601),
    (1306, '2026-11-10 10:00:00-03', 'CANCELADO', 45.00, 'Alameda de Demonstracao', 30, 'Bairro Exemplo 3', 'Caruaru', '55000000', NULL, 103, 603);

-- 6. Itens vendidos (PK composta: id_pedido, id_produto)
INSERT INTO itens_vendidos (id_pedido, id_produto, quantidade, valor_unitario) VALUES
    (1301, 1001, 1, 89.90),
    (1301, 1002, 1, 149.90),
    (1302, 1004, 2, 68.00),
    (1302, 1005, 2, 30.00),
    (1303, 1006, 1, 129.00),
    (1304, 1008, 1, 45.00),
    (1304, 1009, 1, 55.00),
    (1305, 1003, 1, 68.50),
    (1306, 1008, 1, 45.00);

-- 7. Avaliacoes (PK id e FK para pedidos)
INSERT INTO avaliacoes (id, nota, texto_avaliacao, data, id_pedido) VALUES
    (1501, 5, 'Bom acabamento para uma peca artesanal ficticia.', '2026-09-25 09:00:00-03', 1301),
    (1502, 4, 'Entrega dentro do prazo previsto.', '2026-10-12 09:30:00-03', 1302),
    (1503, 5, 'Qualidade adequada ao pedido.', '2026-10-28 10:00:00-03', 1303);

-- Ajuste das sequencias IDENTITY
SELECT setval(pg_get_serial_sequence('public.usuarios', 'id'), (SELECT MAX(id) FROM public.usuarios), true);
SELECT setval(pg_get_serial_sequence('public.enderecos', 'numerador'), (SELECT MAX(numerador) FROM public.enderecos), true);
SELECT setval(pg_get_serial_sequence('public.produtos', 'id'), (SELECT MAX(id) FROM public.produtos), true);
SELECT setval(pg_get_serial_sequence('public.pedidos', 'id'), (SELECT MAX(id) FROM public.pedidos), true);
SELECT setval(pg_get_serial_sequence('public.avaliacoes', 'id'), (SELECT MAX(id) FROM public.avaliacoes), true);

COMMIT;