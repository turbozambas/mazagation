USE cettetpsi0126_14_biblioteca_aula2;
SHOW TABLES;
DESCRIBE livros;
SELECT * FROM livros;

-- 1. Mostra títulos por ordem alfabética crescente.
select titulo from livros order by titulo asc;

-- 2. Mostra títulos e preços do mais caro para o mais barato.
select titulo, preco from livros order by preco desc;

-- 3. Ordena títulos e stock do menor para o maior stock; desempata pelo id.
select titulo, stock, id from livros order by stock, id asc;

-- 4. Mostra títulos e datas da publicação mais recente para a mais antiga, excluindo datas ausentes.
select titulo, data_publicacao from livros where data_publicacao is not null order by data_publicacao asc;

-- 5. Ordena por categoria crescente e, dentro de cada categoria, por preço decrescente.
select * from livros order by categoria asc, preco desc;

-- 6. Ordena por stock decrescente e título crescente.
select * from livros order by stock desc, titulo asc;

-- 7. Mostra as categorias sem repetição, em ordem crescente.
select distinct categoria from livros order by categoria asc;

-- 8. Mostra os autores distintos em ordem alfabética.
select distinct autor from livros order by autor asc;

-- 9. Mostra combinações distintas de categoria e disponibilidade.
select distinct categoria, disponivel from livros order by categoria;

-- 10. Mostra os três livros mais caros.
select * from livros order by preco desc limit 3;

-- 11. Mostra os dois livros mais baratos.
select * from livros order by preco asc limit 2;

-- 12. Mostra os quatro livros com maior stock, desempata pelo id.
select * from livros order by stock desc, id asc limit 4;

-- 13. Mostra os dois livros mais baratos com stock superior a 4.
select * from livros where stock > 4 order by preco asc limit 2;

-- 14. Mostra os três livros de Informática mais caros.
select * from livros where categoria = 'Informática' order by preco desc limit 3;

-- 15. Mostra os livros de Educação ou História por preço crescente.
select * from livros where categoria = 'Educação' or categoria = 'História' order by preco asc;

-- 16. Mostra os títulos que contêm Portug, por ordem alfabética.
select * from livros where titulo like '%Portug%' order by titulo asc;

-- 17. Mostra as categorias distintas dos livros disponíveis.
select distinct disponivel from livros;

-- 18. Mostra os livros com preço entre 15 e 30, por preço decrescente.
select * from livros where preco between 15 and 30 order by preco desc;

-- 19. Mostra a segunda página de três livros, ordenados por id.
select * from livros order by id limit 3 offset 2;

-- 20. Mostra o quarto e quinto livros mais caros.


-- 21. Mostra os dois livros disponíveis mais baratos de Informática ou Educação.