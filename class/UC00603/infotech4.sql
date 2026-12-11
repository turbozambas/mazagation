USE cettetpsi0126_14_biblioteca_aula2;

select * from livros;

-- 1. Lista títulos e preços dos livros de Informática com preço inferior a 30 euros.
select titulo, preco from livros where categoria = 'Informática' and preco <= 30;

-- 2. Lista livros com stock superior a 0 e preço inferior a 20 euros.
select * from livros where stock >= 0 and preco < 20;

-- 3. Lista livros de Literatura ou Educação, utilizando OR.
select * from livros where categoria = 'Literatura' or categoria = 'Educação';

-- 4. Lista livros escritos por Pedro Costa ou Maria Santos.
select * from livros where autor = 'Pedro Costa' or autor = 'Maria Santos';

-- 5. Lista livros que não pertencem à categoria Educação, utilizando NOT.
select * from livros where not (categoria = 'Informática');

-- 6. Lista livros cujo preço está entre 10 e 25 euros, inclusive.
select * from livros where preco between 10 and 25;

-- 7. Lista livros publicados entre 2020-01-01 e 2022-12-31.
select * from livros where data_publicacao between '2020-01-01' and '2021-12-31';

-- 8. Lista livros das categorias História, Educação ou Literatura, utilizando IN.
select * from livros where categoria in ('História','Educação','Literatura');

-- 9. Lista livros com stock igual a 0, 3 ou 7, utilizando IN.
select * from livros where stock in ('0','3','7');

-- 10. Lista títulos que começam por Introdução.
select * from livros where titulo like 'Introdução%';

-- 11. Lista títulos que terminam em Portuguesa ou Portugueses, utilizando LIKE e OR.
select * from livros where titulo like '%Portuguesa' or titulo like '%Portugueses';

-- 12. Lista títulos que contêm a palavra Computadores.
select * from livros where titulo like '%Computadores%';

-- 13. Lista livros cujo autor corresponde ao padrão Ana S_lva.
select * from livros where autor like 'Ana S_lva';

-- 14. Lista livros de Informática ou Literatura que custam menos de 25 euros.
select * from livros where categoria in ('Informática', 'Literatura') and preco < 25;

-- 15. Lista livros disponíveis cujo preço está entre 15 e 30 euros.
select * from livros where disponivel = 1 and preco between 15 and 30;

-- 16. Lista livros sem data de publicação que têm stock superior a 0.
select * from livros where stock > 0 and data_publicacao is null;

-- 17. Lista livros de Educação ou História com stock de pelo menos 8 unidades.
select * from livros where categoria in ('Edicação','História') and stock >= 8;

-- 18. Lista títulos que começam por P e terminam em Web.
select * from livros where titulo like 'P%Web';

-- 19. Lista livros cujo autor tem primeiro nome com três caracteres e apelido Silva.
select * from livros where autor like '___%Silva';

-- 20. Lista títulos cuja segunda letra é a.
select titulo from livros where titulo like '_a%';

-- 21. Lista títulos que contêm Portug mas não contêm Mar.
select titulo from livros where titulo like '%Portug%' and titulo not like '%Mar%';

-- 22. Lista títulos que começam por Redes ou terminam em SQL e custam menos de 30 euros (o preço aplica-se aos dois padrões).
select * from livros where titulo like 'Redes%' and preco < 30 or titulo like '%SQL' and preco < 30;

-- 23. Lista títulos com pelo menos três caracteres, usando _ e %.
select * from livros where titulo like '%___%';