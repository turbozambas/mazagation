use cettetpsi0126_14_infotech;

alter table produtos add garantia int default 24;
alter table produtos add descricao text;
alter table produtos add referencia varchar(20) first;
alter table produtos modify nome varchar(150) not null;
alter table produtos modify preco decimal(10,2) not null;
alter table produtos rename column stock to quantidade;
alter table produtos rename column origem to pais_origem;
alter table produtos drop column descricao;
alter table produtos rename column produtos to equipamentos;
describe produtos;

alter table clientes add morada varchar(150);
alter table clientes add codigo_postal varchar(8);
alter table clientes add localidade varchar(10);
alter table clientes modify telefone varchar(20);
alter table clientes rename column nascimento to data_nascimento;
alter table clientes add tipo_cliente enum("Particular","Empresa") default "Empresa";
alter table clientes add observacoes longtext;
describe clientes;

select * from produtos;
update produtos set preco = '14.90' where id = 1;
update produtos set quantidade = '12' where id = 3;
update produtos set garantia = '36' where id = 4;
update produtos set preco = '579.90', quantidade = 7 where id = 9;
update produtos set ativo = '0' where id = 8;
update produtos set pais_origem = 'Espanha' where id = 10;

select * from clientes;
update clientes set localidade = 'Braga' where id = 1;
update clientes set localidade = 'Porto' where id = 2;
update clientes set telefone = '910000003' where id = 3;
update clientes set email = 'joao.ferreira@example.com' where id = 4;
update clientes set tipo_cliente = 'Empresa' where id = 5;
update clientes set ativo = '0' where id = 6;

delete from produtos where id = 8;
delete from produtos where id = 6;
delete from clientes where id = 6;
select * from produtos;
select * from clientes;

create table fornecedores_teste (
	id int not null auto_increment,
	nome varchar(100) not null,
    telefone varchar(15),
    email varchar(150),
    pais varchar(30) default 'Portugal',
    primary key (id)
) default charset=utf8mb4;

insert into fornecedores_teste (nome, telefone, email, pais)
values ('Jaquim','966666666','kim666@example.net','creeptown'),
('Plim','966666661','plim@example.net','bingo'),
('manel','916666666','manel@example.net','horta');
select * from fornecedores_teste;
alter table fornecedores_teste add column contacto varchar(100);
describe fornecedores_teste;
drop table fornecedores_teste;
describe clientes;
describe produtos;

create table funcionario (
	id int not null auto_increment,
    nome varchar(100) not null,
    email varchar(100) not null unique,
    nif varchar(9) not null unique,
    nascimento date,
    data_contratacao date,
    salario decimal(10,2),
    funcao varchar(60),
    ativo boolean default 1,
    primary key (id)
) default charset=utf8mb4;

