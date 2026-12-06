create database cettetpsi0126_14_infotech default character set utf8mb4 default collate utf8mb4_general_ci;
use cettetpsi0126_14_infotech;

create table produtos(
	id int not null auto_increment,
	nome varchar(100) not null,
	categoria varchar(50) not null,
	marca varchar(50) not null,
	preco decimal(8,2) not null,
	stock int default 0,
	data_entrada date,
	origem varchar(30) default 'Portugal',
	ativo boolean default 1,
	primary key(id)
) default charset=utf8mb4;

create table clientes(
	id int not null auto_increment,
	nome varchar(100) not null,
	email varchar(100) not null unique,
	nif varchar(9) not null unique,
	nascimento date,
	sexo enum('M','F'),
	telefone varchar(15),
	nacionalidade varchar(30) default 'Portugal',
	data_registo date,
	ativo boolean default 1,
	primary key(id)
) default charset=utf8mb4;

insert into produtos (nome, categoria, marca, preco, stock, data_entrada, origem) values
('Rato USB', 'Periféricos', 'Logitech', '12.5', '25', '2026-11-01', default),
('Teclado USB', 'Periféricos', 'HP', '19.9', '15', '2026-11-01', 'Espanha'),
('Monitor 24', 'Monitores', 'Samsung', '129.9', '8', '2026-11-03', 'Alemanha'),
('SSD 500 GB', 'Armazenamento', 'Kingston', '45.9', '20', '2026-11-03', default),
('SSD 1TB', 'Armazenamento', 'Samsung', '79.9', '10', '2026-11-05', 'Alemanha'),
('RAM 8GB', 'Memórias', 'Corsair', '24.5', '18', '2026-11-05', default),
('RAM 16GB', 'Memórias', 'Kingston', '42.9', '12', '2026-11-06', 'Espanha'),
('Webcam HD', 'Periféricos', 'Logitech', '29.9', '7', '2026-11-07', 'França'),
('Portatil 15', 'Computadores', 'Lenovo', '599.9', '5', '2026-11-08', 'Alemanha'),
('Pen USB 64GB', 'Armazenamento', 'SanDisk', '90.9', '30', '2026-11-10', default);

insert into clientes (nome, email, nif, nascimento, sexo, nacionalidade) values
('Ana Silva', 'ana@example.com', '100000001', '1998-05-12', 'F', default),
('Pedro Costa', 'pedro@example.com', '100000002', '1995-08-20', 'M', default),
('Maria Santos', 'maria@example.com', '100000003', '2000-03-15', 'F', 'Brasil'),
('João Ferreira', 'joao@example.com', '100000004', '1992-11-10', 'M', default),
('Sofia Martins', 'sofia@example.com', '100000005', '1999-07-22', 'F', 'França'),
('Carlos Oliveira', 'carlos@example.com', '100000006', '1988-01-18', 'M', default);