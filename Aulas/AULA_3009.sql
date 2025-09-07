30/09 --- Aula de continuação de Stored Procedures
## Recuperar o nome de um cliente, a partir de seu ID
CREATE OR REPLACE FUNCTION matriz.fn_ret_nome_cliente(integer) 
RETURNS varchar AS
$$
	DECLARE 
       v_nome matriz.tb_cliente.nome%TYPE;
    
    BEGIN
       SELECT nome INTO v_nome FROM matriz.tb_cliente 
       WHERE id_cliente = $1;
       RETURN 'Nome do cliente: ' ||v_nome;
    END
$$
LANGUAGE plpgsql;


## Chamando a função
SELECT fn_ret_nome_cliente(121);

### Retorna a tupla (registro) de acordo com o ID
CREATE OR REPLACE FUNCTION fn_ret_nome_cliente_tupla(integer) 
RETURNS varchar AS
$$
	DECLARE 
       v_tupla matriz.tb_cliente%ROWTYPE;    
    BEGIN
       SELECT * INTO v_tupla FROM matriz.tb_cliente 
	   WHERE id_cliente = $1;
       RETURN 'Tupla (linha): ' ||v_tupla;
    END
$$
LANGUAGE plpgsql;

SELECT fn_ret_nome_cliente_tupla(1);
SELECT * FROM matriz.tb_cliente WHERE id = 1;

### Variável do tipo RECORD
CREATE OR REPLACE FUNCTION 
fn_ret_nome_cliente_record(matriz.tb_cliente.id_cliente%TYPE) 
RETURNS text AS
$$
	DECLARE 
       v_linha RECORD;    
    BEGIN
       SELECT * INTO v_linha FROM matriz.tb_cliente WHERE id_cliente = $1;
       IF NOT FOUND THEN
       	 RAISE EXCEPTION 'Cliente % não encontrado',$1;
       ELSE
       	 RETURN 'Cliente encontrado!!';
       END IF;
    END
$$
LANGUAGE plpgsql;
SELECT fn_ret_nome_cliente_record(100);


### CRIAR A TABLE matriz.tb_log
CREATE TABLE matriz.tb_log(
   nome			VARCHAR(30),
   data_hora 		TIMESTAMP,
   id                   INTEGER
);

CREATE OR REPLACE FUNCTION fn_log(pid real, pNome varchar) 
RETURNS timestamp AS
$$
    BEGIN
       INSERT INTO matriz.tb_log VALUES (pNome, now(), pid);
       RETURN now();       
    END
$$
LANGUAGE plpgsql;

SELECT fn_log(12, 'MARCIO');
SELECT * FROM matriz.tb_log;

#### 
CREATE SEQUENCE matriz.sq_categoria;

CREATE TABLE matriz.tb_categoria 
(
    id_categoria 	INTEGER,
    ds_categoria 	VARCHAR(40) NOT NULL,
    fg_ativo		INTEGER NOT NULL,
    PRIMARY KEY(id_categoria)
);


CREATE OR REPLACE FUNCTION fn_categoria(p_id_categoria integer,
                                        p_descricao varchar,
                                        p_flag integer,
                                        p_opcao char)
RETURNS integer AS
$$
	DECLARE 
    	v_id_categoria matriz.tb_categoria.id_categoria%TYPE;
    BEGIN
    	IF p_opcao = 'I' THEN
        	SELECT nextval('matriz.sq_categoria') INTO v_id_categoria;
            INSERT INTO matriz.tb_categoria(id_categoria,ds_categoria,
            fg_ativo) VALUES (v_id_categoria, p_descricao, p_flag);
            RETURN v_id_categoria;        
        ELSIF p_opcao = 'U' THEN
        	UPDATE matriz.tb_categoria SET ds_categoria = p_descricao 
            WHERE id_categoria = p_id_categoria;
        	RETURN p_id_categoria;
        ELSIF p_opcao = 'D' THEN
        	DELETE FROM matriz.tb_categoria 
            WHERE id_categoria = p_id_categoria;
            RETURN 0;
        ELSE
        	RETURN 100;
        END IF;
        EXCEPTION WHEN OTHERS THEN RETURN -1;
    END  
$$
LANGUAGE plpgsql;

SELECT fn_categoria(null, 'CATEGORIA 1', 1, 'I');
SELECT fn_categoria(1, 'CATEGORIA 1 - ALTERADA', 1, 'U');
SELECT fn_categoria(null, 'CATEGORIA 2', 1, 'I');
SELECT fn_categoria(null, 'CATEGORIA 3', 1, 'I');
SELECT fn_categoria(1, NULL, NULL,'D')
SELECT * FROM matriz.tb_categoria;

###### TRIGGER #######
CREATE OR REPLACE FUNCTION fn_empregado_auditoria()
RETURNS trigger AS
$$
	BEGIN
    	IF(tg_op = 'DELETE') THEN
           	INSERT INTO matriz.tb_empregados_auditoria
            SELECT 'E', user, now(),OLD.*;
            RETURN OLD;
    	ELSIF(tg_op = 'UPDATE') THEN
           	INSERT INTO matriz.tb_empregados_auditoria
            SELECT 'A', user, now(),NEW.*;
            RETURN NEW;
    	ELSIF(tg_op = 'INSERT') THEN
           	INSERT INTO matriz.tb_empregados_auditoria
            SELECT 'I', user, now(),NEW.*;
            RETURN NEW;
        END IF;
        RETURN NULL;                   
    END
$$
LANGUAGE plpgsql;


CREATE TRIGGER tg_empregado_auditoria
AFTER INSERT OR UPDATE OR DELETE ON matriz.tb_empregados
FOR EACH ROW EXECUTE PROCEDURE fn_empregado_auditoria();