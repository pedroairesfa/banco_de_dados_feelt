-- LETRA A

create database matriz;

create table funcionarios(
	id int not null,
	nome VARCHAR(40) not null,
	cpf VARCHAR(20) not null,
	id_associacao int not null,
	id_cidade int not null,
	constraint pk_id_funcionario primary key(id),
	foreign key (id_associacao) references associacao_profissional(id),
	foreign key (id_cidade) references cidades(id)
);

create table associacao_profissional(
	id int not null,
	nome VARCHAR(40) not null,
	id_cidade int not null,
	constraint pk_id_projeto primary key(id),
	foreign key (id_cidade) references cidades(id)
);

create table cidades(
	id int not null,
	nome VARCHAR(40) not null,
	estado VARCHAR(40) not null,
	constraint pk_id_cidades primary key(id)
);

insert into cidades values
	(1, 'Uberlandia', 'Minas Gerais'),
	(2, 'Itumbiara', 'Goias'),
	(3, 'Porto Alegre', 'Rio Grande do Sul');

insert into associacao_profissional values	
	(1, 'Taxistas', 'Municipal', 3),
	(2, 'Confeiteiros', 'Estatual',1),
	(3, 'Artesaos','Bairro', 2);
	
insert into funcionarios values	
	(1, 'Pedro Aires', '059.752.377-61', 2, 2),
	(2, 'Luiza Mariel', '075.589.752-68', 1, 3),
	(3, 'Luis Augusto', '895.758.333-69', 3, 1);

	
select * from funcionarios;

select * from associacao_profissional;

select * from cidades;
	
-- LETRA B

create database matriz;

create table funcionarios(
	id int not null,
	nome VARCHAR(40) not null,
	cpf VARCHAR(20) not null,
	id_projeto int not null,
	id_cidade int not null,
	constraint pk_id_funcionario primary key(id),
	foreign key (id_projeto) references projetos(id),
	foreign key (id_cidade) references cidades(id)
);

create table projetos(
	id int not null,
	nome VARCHAR(40) not null,
	descricao VARCHAR(40) not null,
	id_cidade int not null,
	constraint pk_id_projeto primary key(id),
	foreign key (id_cidade) references cidades(id)
);

create table cidades(
	id int not null,
	nome VARCHAR(40) not null,
	estado VARCHAR(40) not null,
	constraint pk_id_cidades primary key(id)
);

insert into cidades values
	(1, 'Uberlandia', 'Minas Gerais'),
	(2, 'Goiania', 'Goias'),
	(3, 'Sao Paulo', 'Sao Paulo');

insert into projetos values	
	(1, 'LOP', 'Linguagens Operacionais Progamaticas', 3),
	(2, 'CECIV', 'Conferencia de estudos', 1),
	(3, 'BDSQL', 'Banco de dados', 2);
	
insert into funcionarios values	
	(1, 'Pedro Aires', '059.752.377-61', 2, 2),
	(2, 'Luiza Mariel', '075.589.752-68', 1, 3);


select *from funcionarios;

select *from projetos;

select *from cidades;
