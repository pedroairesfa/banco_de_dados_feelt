-- Base de dados separada em grupos, esses grupos sao os schemas
create SCHEMA matriz; 
create schema filial_sp;
create schema filial_mg;
create schema filial_pa;

-- Criando uma tabela dentro do schema matriz:
create table matriz.tb_cliente(
id_cliente INTEGER,
  titulo CHAR(4),
nome VARCHAR(32) CONSTRAINT nn_nome NOT NULL,
sobrenome VARCHAR(32) CONSTRAINT nn_sobrenome NOT NULL,
  endereco VARCHAR(62) CONSTRAINT nn_endereco NOT NULL,
  numero VARCHAR(5)  CONSTRAINT nn_numero NOT NULL, 
  complemento VARCHAR(62),
  cep VARCHAR(10),
  cidade VARCHAR(62) CONSTRAINT nn_cidade NOT NULL,
  estado CHAR(2)     CONSTRAINT nn_estado NOT NULL,
  fone_fixo VARCHAR(15) CONSTRAINT nn_fone_fixo NOT NULL,
  fone_movel VARCHAR(15) CONSTRAINT nn_fone_movel NOT NULL,
  fg_ativo INTEGER,
  CONSTRAINT pk_id_cliente PRIMARY KEY(id_cliente)
);

-- CRIANDO FILIAIS
create table filial_sp.tb_cliente(
id_cliente INTEGER,
  titulo CHAR(4),
nome VARCHAR(32) CONSTRAINT nn_nome NOT NULL,
sobrenome VARCHAR(32) CONSTRAINT nn_sobrenome NOT NULL,
  endereco VARCHAR(62) CONSTRAINT nn_endereco NOT NULL,
  numero VARCHAR(5)  CONSTRAINT nn_numero NOT NULL, 
  complemento VARCHAR(62),
  cep VARCHAR(10),
  cidade VARCHAR(62) CONSTRAINT nn_cidade NOT NULL,
  estado CHAR(2)     CONSTRAINT nn_estado NOT NULL,
  fone_fixo VARCHAR(15) CONSTRAINT nn_fone_fixo NOT NULL,
  fone_movel VARCHAR(15) CONSTRAINT nn_fone_movel NOT NULL,
  fg_ativo INTEGER,
  CONSTRAINT pk_id_cliente PRIMARY KEY(id_cliente)
);

create table filial_mg.tb_cliente(
id_cliente INTEGER,
  titulo CHAR(4),
nome VARCHAR(32) CONSTRAINT nn_nome NOT NULL,
sobrenome VARCHAR(32) CONSTRAINT nn_sobrenome NOT NULL,
  endereco VARCHAR(62) CONSTRAINT nn_endereco NOT NULL,
  numero VARCHAR(5)  CONSTRAINT nn_numero NOT NULL, 
  complemento VARCHAR(62),
  cep VARCHAR(10),
  cidade VARCHAR(62) CONSTRAINT nn_cidade NOT NULL,
  estado CHAR(2)     CONSTRAINT nn_estado NOT NULL,
  fone_fixo VARCHAR(15) CONSTRAINT nn_fone_fixo NOT NULL,
  fone_movel VARCHAR(15) CONSTRAINT nn_fone_movel NOT NULL,
  fg_ativo INTEGER,
  CONSTRAINT pk_id_cliente PRIMARY KEY(id_cliente)
);

create table filial_pa.tb_cliente(
id_cliente INTEGER,
  titulo CHAR(4),
nome VARCHAR(32) CONSTRAINT nn_nome NOT NULL,
sobrenome VARCHAR(32) CONSTRAINT nn_sobrenome NOT NULL,
  endereco VARCHAR(62) CONSTRAINT nn_endereco NOT NULL,
  numero VARCHAR(5)  CONSTRAINT nn_numero NOT NULL, 
  complemento VARCHAR(62),
  cep VARCHAR(10),
  cidade VARCHAR(62) CONSTRAINT nn_cidade NOT NULL,
  estado CHAR(2)     CONSTRAINT nn_estado NOT NULL,
  fone_fixo VARCHAR(15) CONSTRAINT nn_fone_fixo NOT NULL,
  fone_movel VARCHAR(15) CONSTRAINT nn_fone_movel NOT NULL,
  fg_ativo INTEGER,
  CONSTRAINT pk_id_cliente PRIMARY KEY(id_cliente)
);

-- Criação da tb_item
CREATE TABLE matriz.tb_item (
 id_item INTEGER,
 ds_item VARCHAR(64) CONSTRAINT nn_ds_item NOT NULL,
 preco_custo NUMERIC(7,2),
 preco_venda NUMERIC(7,2),
 fg_ativo INTEGER,
 CONSTRAINT pk_id_item PRIMARY KEY(id_item)
);

-- Criação da tb_pedido
CREATE TABLE matriz.tb_pedido (
 id_pedido INTEGER ,
 id_cliente INTEGER CONSTRAINT nn_id_cliente NOT NULL,
 dt_compra TIMESTAMP,
 dt_entrega TIMESTAMP,
 valor NUMERIC(7,2),
 fg_ativo INTEGER ,
 CONSTRAINT pk_id_pedido PRIMARY KEY(id_pedido),
 CONSTRAINT fk_ped_id_cliente FOREIGN KEY(id_cliente) 
   REFERENCES matriz.tb_cliente(id_cliente));

-- Criação da tb_item_pedido
CREATE TABLE matriz.tb_item_pedido (
 id_item INTEGER,
 id_pedido INTEGER,
 quantidade INTEGER,
 CONSTRAINT pk_item_pedido PRIMARY KEY(id_item, id_pedido),
 CONSTRAINT fk_ped_id_item FOREIGN KEY(id_item) 
   REFERENCES matriz.tb_item(id_item),
 CONSTRAINT fk_ped_id_pedido FOREIGN KEY(id_pedido) 
   REFERENCES matriz.tb_pedido(id_pedido));

-- Criação da tb_codigo_barras
CREATE TABLE matriz.tb_codigo_barras (
 codigo_barras INTEGER CONSTRAINT nn_codigo_barras NOT NULL,
 id_item INTEGER CONSTRAINT nn_id_item NOT NULL,
 CONSTRAINT fk_cod_id_item FOREIGN KEY(id_item) 
    REFERENCES matriz.tb_item(id_item)
);

-- Criação da tb_estoque
CREATE TABLE matriz.tb_estoque (
 id_item INTEGER,
 quantidade INTEGER,
 CONSTRAINT pk_est_id_item PRIMARY KEY(id_item),
 CONSTRAINT fk_est_id_item FOREIGN KEY(id_item) 
   REFERENCES matriz.tb_item(id_item)
);
-----------------------------------------
create table carro (
id integer not null,
placa varchar(50) not null,
modelo varchar(50) not null,
tipo varchar(50) not null,
constraint carro_placa_un unique(placa),
constraint carro_tipo_check 
check(tipo in ('Hatch', 'Sedan', 'Suv')),
constraint carro_id_carro_pk primary key(id)
)

--Primeira forma de inserir valores na tabela
insert into carro(id, placa, modelo, tipo)
values (1, 'ABC1234', 'Fusca', 'Hatch');
--Segunda forma de inserir valores na tabela
insert into carro values (2, 'DEF456', 'Fiat', 'Hatch');
--Podemos inserir fora de ordem
insert into carro(placa,modelo,id,tipo)
values('HIJ1234', 'HB20', 3, 'Hatch');

-- insert com mais de um registro
insert into carro(id, placa, modelo, tipo) values
(5, 'DEF-1111', 'HB20', 'Hatch'),
(6, 'GHI-1111', 'Creta', 'Suv')

--ALTER != UPDATE (um está relacionado a estrutura e outro esta relacionado ao registro)
--DROP != DELETE
-- CREATE != INSERT
alter table carro add column combustivel varchar(20);
update carro set combustivel = 'gasolina' where id = 1

alter table carro alter column combustivel set not null
alter table carro add column tanque numeric(9,3) default(0)
alter table carro add constraint chk_tanque check(tanque>=0)

select *from carro;

create database empresaHYZ;