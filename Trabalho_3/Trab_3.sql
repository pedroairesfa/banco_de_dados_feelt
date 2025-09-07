-- Criando a database

CREATE TABLE empresa.tb_categorias (
    id_categoria INTEGER PRIMARY KEY,
    tituloCategoria VARCHAR(100),
    descricaoCategoria VARCHAR(255),
    fg_ativo INTEGER
);

CREATE TABLE empresa.tb_fornecedores (
    id_fornecedor INTEGER PRIMARY KEY,
    cnpj VARCHAR(20),
    razaoSocial VARCHAR(255),
    telefone VARCHAR(15),
    endereco VARCHAR(255),
    contato VARCHAR(100),
    fg_ativo INTEGER
);

CREATE TABLE empresa.tb_produtos (
    id_produto INTEGER PRIMARY KEY,
    id_fornecedor INTEGER,
    id_categoria INTEGER,
    nomeProduto VARCHAR(100),
    descricaoProduto VARCHAR(255),
    valorUnitario NUMERIC(10, 2),
    quantidade INTEGER,
    quantidadeMinima INTEGER,
    fg_ativo INTEGER,
    FOREIGN KEY (id_fornecedor) REFERENCES empresa.tb_fornecedores(id_fornecedor),
    FOREIGN KEY (id_categoria) REFERENCES empresa.tb_categorias(id_categoria)
);

CREATE TABLE empresa.tb_compras (
    id_compra INTEGER PRIMARY KEY,
    id_fornecedor INTEGER,
    id_produto INTEGER,
    id_categoria INTEGER,
    dataCompra DATE,
    valorTotal NUMERIC(10, 2),
    quantidade INTEGER,
    fg_ativo INTEGER,
    FOREIGN KEY (id_fornecedor) REFERENCES empresa.tb_fornecedores(id_fornecedor),
    FOREIGN KEY (id_produto) REFERENCES empresa.tb_produtos(id_produto),
    FOREIGN KEY (id_categoria) REFERENCES empresa.tb_categorias(id_categoria)
);

CREATE TABLE empresa.tb_vendedores (
    id_vendedor INTEGER PRIMARY KEY,
    cpf VARCHAR(14),
    nome VARCHAR(100),
    carteiraTrabalho VARCHAR(20),
    telefone VARCHAR(15),
    dataAdmissao DATE,
    fg_ativo INTEGER
);

CREATE TABLE empresa.tb_vendas (
    id_venda INTEGER PRIMARY KEY,
    id_vendedor INTEGER,
    id_categoria INTEGER,
    id_produto INTEGER,
    dataVenda DATE,
    valorTotal NUMERIC(10, 2),
    quantidade INTEGER,
    fg_ativo INTEGER,
    FOREIGN KEY (id_vendedor) REFERENCES empresa.tb_vendedores(id_vendedor),
    FOREIGN KEY (id_categoria) REFERENCES empresa.tb_categorias(id_categoria),
    FOREIGN KEY (id_produto) REFERENCES empresa.tb_produtos(id_produto)
);

INSERT INTO empresa.tb_categorias (id_categoria, tituloCategoria, descricaoCategoria, fg_ativo)
VALUES 
    (1, 'Brinquedos', 'Descrição de produtos infanto/juvenil', 1),
    (2, 'Bebês e Cia', 'Descrição de produtos para bebês', 1),
    (3, 'Casa e Decoração', 'Descrição de produtos para casa/lar', 1),
    (4, 'Colecionáveis', 'Descrição de produtos destinados para colecionadores', 1),
    (5, 'Construção e Ferramentas', 'Descrição de produtos para construção civil', 1);

INSERT INTO empresa.tb_fornecedores (id_fornecedor, cnpj, razaoSocial, telefone, endereco, contato, fg_ativo)
    VALUES 
    (1, '01.123.456/0001-01', 'Nome da Empresa 1', '21 3456 7887', 'Av Nove de Julho, 1347', 'contato01@gmail.com', 1),
    (2, '02.456.789/0001-02', 'Nome da Empresa 2', '16 3876 1234', 'Rua Rui Barbosa, 800 Conjunto B', 'contato2@uol.com.br', 1),
    (3, '03.678.901/0001-03', 'Nome da Empresa 3', '15 6543 9981', 'Rua José Bonifácio, 35', 'contato3@hotmail.com', 1),
    (4, '04.890.123/0001-04', 'Nome da Empresa 4', '11 5678 9877', 'Av Presidente Vargas, 1254', 'contato4@yahoo.com', 1),
    (5, '05.012.345/0001-05', 'Nome da Empresa 5', '19 3656 4584', 'Rua Rafael Mendes, 78 - Sala 13', 'contato5@gmail.com',1);

insert into empresa.tb_produtos  (id_produto, id_fornecedor, id_categoria, nomeproduto, descricaoproduto, valorunitario, quantidade, quantidademinima, fg_ativo) values
(1, 5, 2, 'Banheira para Bebê', 'Descrição da Banheira para Bebê', 55.87, 7, 10, 1),	
(2, 4, 1, 'Kit de Mágicas', 'Descrição do Kit de Mágicas', 89.90, 12, 15, 1),
(3, 3, 3, 'Tapete', 'Descrição do Tapete', 15.00, 115, 50, 1),
(4, 2, 4, 'Selo', 'Descrição do Selo', 198.75, 200, 10, 1),
(5, 1, 5, 'Fechadura', 'Descrição da Fechadura', 125.65, 50, 15, 1),
(6, 1, 2, 'Base de Cadeira para Auto', 'Descrição da Base de Cadeira para Auto', 99.15, 3, 5, 1),
(7, 2, 1, 'Jogo de Dominó', 'Descrição do Jogo de Dominó', 8.95, 145, 10, 1),
(8, 4, 4, 'Bonecas de Porcelana', 'Descrição das Bonecas de Porcelana', 134.34, 115, 20, 1);

insert into empresa.tb_vendedores (id_vendedor , cpf, nome, carteiratrabalho, telefone, dataadmissao, fg_ativo) values
(1, '123.456.789-01', 'José Ferreira Guedes', '09876', '16 1234 5678', '1990-02-01', 1),
(2, '876.122.341-87', 'Fabio Nunes Freitas', '87622', '19 3635 7865', '1996-12-25', 1),
(3, '456.111.098-34', 'Michelle Rodrigues', '77665', '21 99887 3256', '2012-08-13', 1),
(4, '345.123.834-18', 'Hélia do Nascimento', '98123', '15 4543 3211', '2013-07-31', 1),
(5, '654.321.998-24', 'Matheus Zucolotto Dias', '08006', '16 98765 8976', '2014-04-15', 1);

insert into empresa.tb_compras (id_compra, id_fornecedor, id_produto, id_categoria , datacompra, valortotal, quantidade, fg_ativo) values
(10, 5, 1, 2, '2014-01-01', 167.61, 3, 1),
(20, 4, 2, 1, '2013-07-25', 629.30, 7, 1),
(30, 3, 3, 3, '2013-09-11', 30.00, 2, 1),
(40, 2, 4, 4, '2014-10-23', 397.50, 2, 1),
(50, 1, 5, 5, '2013-11-05', 125.65, 1, 1),
(60, 1, 6, 2, '2014-12-07', 297.45, 3, 1),
(70, 2, 7, 1, '2013-04-17', 358.00, 40, 1),
(80, 4, 8, 4, '2013-12-25', 1746.42, 13, 1);

insert into empresa.tb_vendas (id_venda, id_vendedor, id_categoria, id_produto, datavenda, valortotal, quantidade, fg_ativo) values
(100, 5, 2, 1, '2013-01-03', 446.96, 8, 1),
(110, 5, 1, 2, '2013-09-15', 719.20, 8, 1),
(120, 4, 3, 3, '2014-07-25', 75.00, 5, 1),
(130, 3, 4, 4, '2014-03-13', 596.25, 3, 1),
(140, 2, 5, 5, '2014-02-28', 251.30, 2, 1),
(150, 1, 2, 6, '2013-02-05', 99.15, 1, 1),
(160, 1, 1, 7, '2014-04-21', 89.50, 10, 1),
(170, 3, 4, 8, '2014-11-17', 537.36, 4, 1),
(180, 1, 4, 4, '2014-12-09', 198.75, 1, 1),
(190, 5, 5, 5, '2013-10-28', 198.30, 2, 1);

-- 3 - Elabore uma consulta para exibir o ID do produto, com a descrição dos produtos mais 
-- comercializados (vendidos) entre o período de 01/01/2013 a 31/12/2014.
SELECT tp.id_produto, tp.descricaoproduto
FROM empresa.tb_produtos tp
INNER JOIN empresa.tb_vendas tve ON tp.id_produto = tve.id_produto
WHERE tve.datavenda BETWEEN '2013-01-01' AND '2014-12-31'
GROUP BY tp.id_produto, tp.descricaoproduto
ORDER BY SUM(tve.quantidade) DESC;

-- 4 - Elabore uma consulta para exibir o ID do produto, com a descrição dos produtos menos 
-- comercializados (vendidos) entre o período de 01/01/2013 a 31/12/2014.
SELECT tp.id_produto, tp.descricaoproduto
FROM empresa.tb_produtos tp
INNER JOIN empresa.tb_vendas tve ON tp.id_produto = tve.id_produto
WHERE tve.datavenda BETWEEN '2013-01-01' AND '2014-12-31'
GROUP BY tp.id_produto, tp.descricaoproduto
ORDER BY SUM(tve.quantidade) ASC;

-- 5 - Elabore uma consulta para exibir o volume de vendas por categoria de produto no período de 
-- 01/01/2013 a 31/12/2014.
SELECT tc.titulocategoria,
SUM(tve.quantidade) AS "Volume Vendas"
FROM empresa.tb_categorias tc
INNER JOIN empresa.tb_vendas tve ON tc.id_categoria = tve.id_categoria
GROUP BY tc.titulocategoria
ORDER BY SUM(tve.quantidade) DESC;

-- 6 - Elabore uma consulta para exibir o CPF e NOME do vendedor que obteve a maior quantidade de
-- vendas no período de 01/01/2013 a 31/12/2014.
SELECT 
    tvo.cpf, 
    tvo.nome,
    SUM(tve.quantidade) AS "Quantidade de Vendas"
FROM 
    empresa.tb_vendedores tvo
INNER JOIN 
    empresa.tb_vendas tve ON tvo.id_vendedor = tve.id_vendedor
WHERE 
    tve.datavenda BETWEEN '2013-01-01' AND '2014-12-31'
GROUP BY 
    tvo.cpf, tvo.nome
ORDER BY 
    SUM(tve.quantidade) DESC;

-- 7 - Elabore uma consulta para exibir o CPF e NOME do vendedor que obteve o maior valor de 
-- vendas no período de 01/01/2013 a 31/12/2014.
SELECT 
    tvo.cpf, 
    tvo.nome 
FROM 
    empresa.tb_vendedores tvo 
INNER JOIN 
    empresa.tb_vendas tve ON tve.id_vendedor = tvo.id_vendedor 
WHERE 
    tve.datavenda BETWEEN '2013-01-01' AND '2014-12-31'
GROUP BY 
    tvo.cpf, tvo.nome 
ORDER BY 
    SUM(tve.valortotal) DESC
LIMIT 1;

-- 8 - Elabore uma consulta para exibir o CNPJ e Razão Social dos fornecedores que mais venderam 
-- no período de 01/01/2013 a 31/12/2014.
SELECT 
    tf.cnpj, 
    tf.razaosocial, 
    SUM(tc.quantidade) AS "Total Quantidade Comprada"
FROM 
    empresa.tb_fornecedores tf
INNER JOIN 
    empresa.tb_compras tc ON tc.id_fornecedor = tf.id_fornecedor 
WHERE 
    tc.datacompra BETWEEN '2013-01-01' AND '2014-12-31'
GROUP BY 
    tf.cnpj, tf.razaosocial 
ORDER BY 
    SUM(tc.quantidade) DESC;

-- 9 - Elabore uma consulta para exibir o nome do produto, sua descrição, quantidade, quantidade 
-- mínima, CNPJ (fornecedor), razão social (fornecedor) e telefone (fornecedor) dos produtos com 
-- suas respectivas quantidades em estoque cujo nível se encontra crítico.
SELECT 
tp.nomeproduto, tp.descricaoproduto, tp.quantidade, tp.quantidademinima, 
tf.cnpj, tf.razaosocial, tf.telefone
FROM empresa.tb_produtos tp 
INNER JOIN empresa.tb_fornecedores tf ON tf.id_fornecedor = tp.id_fornecedor 
WHERE tp.quantidade < tp.quantidademinima 
ORDER BY (tp.quantidademinima - tp.quantidade) DESC;

