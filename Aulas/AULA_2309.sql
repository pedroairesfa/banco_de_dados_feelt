CREATE OR REPLACE FUNCTION fn_teste(real, real) RETURNS real AS 
$$
BEGIN 
    RETURN $1 + $2;
END
$$
LANGUAGE plpgsql;


CREATE OR REPLACE FUNCTION fn_teste2(pNum1 real, pNum2 real) 
RETURNS real AS 
$$
BEGIN 
    RETURN pNum1 + pNum2;
END
$$
LANGUAGE plpgsql;

CREATE OR REPLACE FUNCTION fn_teste3(pNum1 real, pNum2 real) 
RETURNS varchar AS 
$$
declare
	pSoma real;
BEGIN 
    pSoma = pNum1 + pNum2;
	RETURN 'O valor da soma -> ' || pSoma;
END
$$
LANGUAGE plpgsql;

create or replace function fn_ret_nome_cliente (integer)
returns varchar as 
$$
	declare 
		v_nome matriz.tb_cliente.nome%type;
	begin
		select nome into v_nome from matriz.tb_cliente where id_cliente = $1;
		return 'Nome do cliente: ' || v_nome;
	end
$$
LANGUAGE plpgsql;


select fn_ret_nome_cliente(2);
	

SELECT id_cliente, titulo, nome, sobrenome, endereco, numero, complemento, cep, cidade, estado, fone_fixo, fone_movel, fg_ativo
FROM matriz.tb_cliente;

SELECT dt_entrega, CAST(dt_entrega AS CHAR(10)) FROM matriz.tb_pedido;
SELECT preco_venda, preco_venda::INTEGER AS "GUiA de Preço" 
FROM tb_item WHERE preco_venda > 5.00;

SELECT ds_item, substr(ds_item, 3, 5), preco_venda, round(preco_venda, 1)
FROM matriz.tb_item;

SELECT i.id_item, i.ds_item, e.quantidade, CURRENT_TIMESTAMP
FROM tb_item i JOIN tb_estoque e ON (i.id_item = e.id_item);

SELECT CURRENT_USER, CURRENT_TIME

CREATE TEMPORARY TABLE tb_aud_cliente_cunha AS SELECT * FROM matriz.tb_cliente 

SELECT * FROM tb_aud_cliente_cunha
DROP TABLE matriz.tb_aud_cliente_cunha


SELECT * FROM matriz.tb_exemplo
DROP TABLE matriz.tb_exemplo


--LIKE E INHERITS
CREATE TABLE matriz.tb_cidades(
	nome VARCHAR(30),
	populacao NUMERIC,
	altitude INT
)

CREATE TABLE matriz.tb_capitais(
	uf CHAR(2)
)INHERITS (matriz.tb_cidades)

CREATE TABLE matriz.tb_capitais(
	uf CHAR(2),
	LIKE matriz.tb_cidades
) 


INSERT INTO matriz.tb_cidades VALUES ('Uberlandia',600000,12);
SELECT * from matriz.tb_cidades;
SELECT * from matriz.tb_capitais;
DELETE FROM matriz.tb_capitais
INSERT INTO matriz.tb_capitais VALUES ('MG','Uberaba',600000,12);
DROP TABLE matriz.tb_cidades
DROP TABLE matriz.tb_capitais


create table funcionario(
         matricula int,
         nome varchar,
         dataNascimento Date,
         primary key(matricula)
)

create table gerente(
         percentParticipacaLucro int,
         telCel varchar
) inherits (funcionario);

SELECT * FROM funcionario;
SELECT * FROM gerente


--insert into gerente values (1000, 'Hesley', '01/01/1975', 10, '99999999');
--insert into funcionario values (2000, 'Maria', '02/02/1980');