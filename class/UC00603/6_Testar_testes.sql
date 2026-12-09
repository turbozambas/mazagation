-- 6 — Testar restrições
-- Executar os testes rejeitados separadamente, sem os comentários:
-- Teste 1 :erro 1062 (duplicado) 
INSERT INTO clientes (nome,email,nif)
VALUES ('Teste','ana@example.com','100000099');
-- Teste 2 :erro 1062 (duplicado)
INSERT INTO clientes (nome,email,nif)
VALUES ('Teste','teste@example.com','100000001');
-- Teste 3 :erro 1048 (NULL); 
INSERT INTO clientes (nome,email,nif)
VALUES (NULL,'teste@example.com','100000099');

SELECT * FROM clientes;
-- Teste 4 : stock 0
INSERT INTO produtos (id,nome,categoria,marca,preco)
VALUES (101,'Produto Teste 4','Teste','Teste',1.00);
-- Teste 5 : origem Portugal
INSERT INTO produtos (id,nome,categoria,marca,preco,stock)
VALUES (102,'Produto Teste 5','Teste','Teste',1.00,2);
-- Teste 6 : data/hora automática 
INSERT INTO clientes (id,nome,email,nif)
VALUES (103,'Cliente Teste 6','teste@example.com','100000099');

SELECT * FROM produtos;
SELECT * FROM clientes;
-- Teste 2 :erro 1062 (duplicado)
INSERT INTO produtos (id,nome,categoria,marca,preco)
VALUES (1,'Teste','Teste','Teste',1.00);

-- Apagar testes
SELECT * FROM produtos WHERE id = 101;
SELECT * FROM produtos WHERE id = 102;
SELECT * FROM clientes WHERE id = 103;
DELETE FROM produtos WHERE id = 101;
DELETE FROM produtos WHERE id = 102;
DELETE FROM clientes WHERE id = 103;
