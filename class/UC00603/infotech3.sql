CREATE DATABASE cettetpsi0126_14_biblioteca_aula2;
USE cettetpsi0126_14_biblioteca_aula2;
CREATE TABLE livros (
 id INT AUTO_INCREMENT PRIMARY KEY,
 titulo VARCHAR(100) NOT NULL,
 autor VARCHAR(100) NOT NULL,
 categoria VARCHAR(50) NOT NULL,
 preco DECIMAL(6,2) NOT NULL,
 stock INT DEFAULT 0,
 data_publicacao DATE,
 disponivel BOOLEAN DEFAULT 1
);

INSERT INTO livros
(titulo, autor, categoria, preco, stock, data_publicacao, disponivel)
VALUES
('Introdução ao Python', 'Ana Silva', 'Informática', 25.9, 10, '2024-01-15', 1),
('Redes de Computadores', 'Pedro Costa', 'Informática', 32.5, 5, '2023-06-20', 1),
('História de Portugal', 'Maria Santos', 'História', 18, 8, '2020-03-10', 1),
('Matemática Básica', 'João Ferreira', 'Educação', 15, 12, '2022-09-01', 1),
('Aprender SQL', 'Carlos Martins', 'Informática', 22.5, 0, '2025-02-12', 0),
('O Mar Português', 'Sofia Lopes', 'Literatura', 12.9, 7, '2019-05-20', 1),
('Programação Web', 'Ana Silva', 'Informática', 29.9, 4, '2024-10-05', 1),
('Geografia Mundial', 'Rui Oliveira', 'Educação', 20, 6, '2021-07-15', 1),
('Contos Portugueses', 'Maria Santos', 'Literatura', 10, 0, '2018-11-25', 0),
('Segurança Informática', 'Pedro Costa', 'Informática', 35, 3, NULL, 1);

-- Grupo A
-- 1. Apresenta todos os dados dos livros
select * from livros;

-- 2. Apresenta apenas os títulos e os autores.
select titulo, autor from livros;

-- 3. Apresenta o título, a categoria e o preço.
select titulo, categoria, preco from livros;

-- 4. Apresenta o stock e o título, por esta ordem.
select stock, titulo from livros;

-- Grupo B
-- 5. Apresenta todos os livros de Literatura
select * from livros where categoria = "Literatura";

-- 6. Apresenta os títulos e preços dos livros que custam mais de 25 euros.
select titulo, preco from livros where preco > 25;

-- 7. Apresenta os títulos e preços dos livros que custam menos de 15 euros.
select titulo, preco from livros where preco < 15;

-- 8. Apresenta os livros com pelo menos cinco unidades em stock
select * from livros where stock >= 5;

-- 9. Apresenta os livros com, no máximo, quatro unidades em stock
select * from livros where stock <= 4;

-- 10. Apresenta os títulos dos livros de categoria diferente de Informática.
select titulo from livros where categoria <> 'Informática';

-- 11. Apresenta os livros sem unidades em stock
select * from livros where stock = 0;

-- 12. Apresenta os livros que custam exatamente 20 euros
select * from livros where preco = 20;

-- Grupo C
-- 13. Apresenta os livros escritos por Ana Silva.
select * from livros where autor = "Ana Silva";

-- 14. Apresenta os livros publicados a partir de 1 de janeiro de 2024, inclusive.
select * from livros where data_publicacao >= '2024-01-01';

-- 15. Apresenta os títulos dos livros indisponíveis.
select * from livros where disponivel = 0;

-- 16. Apresenta os livros sem data de publicação registada
select * from livros where data_publicacao is null;

-- 17. Apresenta os livros com data de publicação registada.
select * from livros where data_publicacao is not null;

