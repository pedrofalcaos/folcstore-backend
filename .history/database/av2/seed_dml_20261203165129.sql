-- FOLCSTORE AV2 - dados integralmente ficticios para o modelo de 8 tabelas.
-- Rodar SOMENTE apos ddl.sql em banco vazio. Os valores de senha sao placeholders,
-- nao hashes de autenticacao validos; nao utilizar os dados em producao.
BEGIN;
SET LOCAL search_path TO public;

DO $guard$
DECLARE tbl TEXT; has_rows BOOLEAN;
BEGIN
    FOREACH tbl IN ARRAY ARRAY[
      'compradores','artesaos','administradores','enderecos',
      'produtos','pedidos','itens_vendidos','avaliacoes'
    ] LOOP
        EXECUTE format('SELECT EXISTS (SELECT 1 FROM public.%I)',tbl) INTO has_rows;
        IF has_rows THEN
            RAISE EXCEPTION 'Seed bloqueado: a tabela % ja tem registros', tbl;
        END IF;
    END LOOP;
END $guard$;

INSERT INTO compradores(id,nome,email,senha) VALUES
 (101,'Compradora Ficticia 101','compradora101@example.test','HASH_FICTICIO_DEMO'),
 (102,'Comprador Ficticio 102','comprador102@example.test','HASH_FICTICIO_DEMO'),
 (103,'Compradora Ficticia 103','compradora103@example.test','HASH_FICTICIO_DEMO'),
 (104,'Comprador Ficticio 104','comprador104@example.test','HASH_FICTICIO_DEMO');

INSERT INTO artesaos(id,nome,email,senha,biografia) VALUES
 (201,'Atelie Barro Inventado','artesao201@example.test','HASH_FICTICIO_DEMO','Ceramicas feitas a mao no Agreste.'),
 (202,'Oficina Trama Ficticia','artesao202@example.test','HASH_FICTICIO_DEMO','Trancado artesanal em fibras naturais.'),
 (203,'Tear do Horizonte Imaginario','artesao203@example.test','HASH_FICTICIO_DEMO','Tecidos artesanais em tear manual.'),
 (204,'Oficina Semente do Sertao','artesao204@example.test','HASH_FICTICIO_DEMO','Arte em sementes, madeira e cabaca.');

INSERT INTO administradores(id,nome,email,senha) VALUES
 (301,'Administrador Ficticio 301','admin301@example.test','HASH_FICTICIO_DEMO'),
 (302,'Administradora Ficticia 302','admin302@example.test','HASH_FICTICIO_DEMO'),
 (303,'Administrador Ficticio 303','admin303@example.test','HASH_FICTICIO_DEMO');

-- numerador reinicia para cada comprador. A PK e (id_comprador,numerador).
INSERT INTO enderecos(numerador,id_comprador,bairro,numero,rua,cidade,complemento,cep) VALUES
 (1,101,'Bairro Ficticio A',10,'Rua das Artes','Recife','Apto demonstrativo','50000000'),
 (2,101,'Bairro Ficticio B',25,'Travessa do Mercado','Olinda',NULL,'53000000'),
 (1,102,'Bairro Ficticio C',30,'Alameda da Ceramica','Caruaru','Casa 2','55000000'),
 (2,102,'Bairro Ficticio D',50,'Rua do Artesanato','Recife',NULL,'51000000'),
 (1,103,'Bairro Ficticio E',70,'Rua do Sertao','Petrolina',NULL,'56000000'),
 (1,104,'Bairro Ficticio F',15,'Praca das Cores','Garanhuns',NULL,'55200000');

INSERT INTO produtos(id,id_artesao,nome,estoque,descricao,preco) VALUES
 (1001,201,'Vaso de barro pintado',8,'Vaso artesanal com pintura geometrica.',89.90),
 (1002,201,'Moringa de barro',3,'Moringa de ceramica moldada manualmente.',149.90),
 (1003,201,'Escultura de argila',1,'Peca unica em argila.',249.00),
 (1004,202,'Bolsa de palha trancada',12,'Bolsa feita com palha natural.',68.00),
 (1005,202,'Porta-copos de palha',20,'Conjunto de porta-copos artesanais.',32.50),
 (1006,202,'Cesto de palha',7,'Cesto de fibras vegetais.',115.00),
 (1007,203,'Tapete de tear',4,'Tapete artesanal de algodao.',129.00),
 (1008,203,'Manta tecida',6,'Manta de algodao em tear.',185.00),
 (1009,203,'Jogo americano tecido',12,'Jogo americano confeccionado a mao.',59.00),
 (1010,204,'Colar de sementes',8,'Colar artesanal de sementes.',45.00),
 (1011,204,'Brincos de madeira',9,'Brincos com entalhe manual.',55.00),
 (1012,204,'Ganza de cabaca',1,'Instrumento artesanal de percussao.',380.00);

-- Endereco de entrega e uma copia dos campos, sem FK de pedido para enderecos:
-- corresponde ao modelo logico entregue.
-- status: 0=PENDENTE;1=CONFIRMADO;2=PREPARACAO;3=ENVIADO;4=ENTREGUE;5=CANCELADO.
INSERT INTO pedidos(id,id_artesao,id_comprador,data,status,valor_total,
                    complemento,numero,rua,bairro,cep,cidade) VALUES
 (501,201,101,'2026-11-01 10:00:00-03',4,329.70,'Apto demonstrativo',10,'Rua das Artes','Bairro Ficticio A','50000000','Recife'),
 (502,202,102,'2026-11-02 11:00:00-03',4,165.50,'Casa 2',30,'Alameda da Ceramica','Bairro Ficticio C','55000000','Caruaru'),
 (503,203,103,'2026-11-03 12:00:00-03',4,314.00,NULL,70,'Rua do Sertao','Bairro Ficticio E','56000000','Petrolina'),
 (504,204,101,'2026-11-04 13:00:00-03',4,145.00,'Apto demonstrativo',10,'Rua das Artes','Bairro Ficticio A','50000000','Recife'),
 (505,201,104,'2026-11-05 14:00:00-03',0,249.00,NULL,15,'Praca das Cores','Bairro Ficticio F','55200000','Garanhuns'),
 (506,203,102,'2026-11-06 15:00:00-03',3,177.00,'Casa 2',30,'Alameda da Ceramica','Bairro Ficticio C','55000000','Caruaru'),
 (507,204,103,'2026-11-07 16:00:00-03',2,380.00,NULL,70,'Rua do Sertao','Bairro Ficticio E','56000000','Petrolina'),
 (508,202,104,'2026-11-08 17:00:00-03',5,230.00,NULL,15,'Praca das Cores','Bairro Ficticio F','55200000','Garanhuns');

INSERT INTO itens_vendidos(id_pedido,id_produto,quantidade,valor_unitario) VALUES
 (501,1001,2,89.90), (501,1002,1,149.90),
 (502,1004,1,68.00), (502,1005,3,32.50),
 (503,1007,1,129.00), (503,1008,1,185.00),
 (504,1010,2,45.00), (504,1011,1,55.00),
 (505,1003,1,249.00),
 (506,1009,3,59.00),
 (507,1012,1,380.00),
 (508,1006,2,115.00);

-- A avaliacao e unica por pedido e todos os pedidos avaliados estao ENTREGUES.
INSERT INTO avaliacoes(id_pedido,nota,texto_avaliacao) VALUES
 (501,5,'Pecas bonitas e bem embaladas.'),
 (502,4,'Bons itens de fibras naturais.'),
 (503,5,'Otima qualidade no tecido.'),
 (504,5,'Gostei do acabamento artesanal.');

-- Sincroniza sequences IDENTITY com os IDs demonstrativos inseridos explicitamente.
SELECT setval(pg_get_serial_sequence('compradores','id'),(SELECT max(id) FROM compradores));
SELECT setval(pg_get_serial_sequence('artesaos','id'),(SELECT max(id) FROM artesaos));
SELECT setval(pg_get_serial_sequence('administradores','id'),(SELECT max(id) FROM administradores));
SELECT setval(pg_get_serial_sequence('produtos','id'),(SELECT max(id) FROM produtos));
SELECT setval(pg_get_serial_sequence('pedidos','id'),(SELECT max(id) FROM pedidos));

COMMIT;
