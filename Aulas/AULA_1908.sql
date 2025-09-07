-- Aula 19/08/2024

-- SUBQUERRIES

SELECT * FROM matriz.tb_cliente WHERE cidade IN ('São Paulo', 'Belo Horizonte');
SELECT * FROM matriz.tb_cliente WHERE nome LIKE 'A%' -- Começa com A.
SELECT * FROM matriz.tb_cliente WHERE nome LIKE '%o' -- Termina com o.
SELECT * FROM matriz.tb_cliente WHERE nome LIKE '_____' -- 5 caracteres.
SELECT * FROM matriz.tb_cliente WHERE nome LIKE '___a' -- 4 caracteres + termina com a.

SELECT * FROM matriz.tb_cliente OFFSET 3 LIMIT 5 -- Pula quatro e mostra 5 no total.

-- Recuperar os itens dos pedidos, decricao dos produtos e o valor de cada item:
SELECT ip.id_pedido, ip.id_item, i.ds_item, ip.quantidade, i.preco_venda, 
ip.quantidade * i.preco_venda AS "Preço_Total_Item" FROM matriz.tb_item_pedido ip, 
matriz.tb_item i WHERE ip.id_item = i.id_item -- Apenas dos itens que foram pedidos.

-- Recuperar o total do pedido:
SELECT ip.id_pedido, SUM(ip.quantidade * i.preco_venda) AS "Preço_Total_Pedido"
FROM matriz.tb_item_pedido ip, matriz.tb_item i 
WHERE ip.id_item = i.id_item 
GROUP BY ip.id_pedido ORDER BY ip.id_pedido -- Group by junta os resultados de um mesmo id_pedido.

-- Recuperar o total do pedido e o nome do cliente:
SELECT p.id_pedido, p.id_cliente,
-- Cria duas colunas: uma com o id do pedido e o id do cliente que fez o pedido.
(SELECT c.nome FROM matriz.tb_cliente c WHERE c.id_cliente = p.id_cliente),
-- Cria uma coluna com o nome do cliente apenas se esse cliente fez um pedido.
(SELECT SUM(ip.quantidade * i.preco_venda) AS "Preço_Total_Pedido"
FROM matriz.tb_item_pedido ip, matriz.tb_item i 
WHERE ip.id_item = i.id_item AND p.id_pedido = ip.id_pedido 
GROUP BY ip.id_pedido ORDER BY ip.id_pedido)
-- Cria uma coluna que soma o valor de cada item pedido * seu preço (preço total do pedido)
-- where item foi pedido & ele faz parte de um único pedido.
FROM matriz.tb_pedido p, matriz.tb_cliente c WHERE p.id_cliente = c.id_cliente

-- JOINS

SELECT pedido.id_pedido, cliente.id_cliente, cliente.nome, cliente.sobrenome 
FROM matriz.tb_cliente cliente INNER JOIN matriz.tb_pedido pedido 
ON pedido.id_cliente = cliente.id_cliente 
-- Intersec de cliente e pedido através da chave id cliente (mostrará apenas os clientes que fizeram pedido)

SELECT pedido.id_pedido,item_pedido.quantidade 
FROM matriz.tb_pedido pedido INNER JOIN matriz.tb_item_pedido item_pedido
ON pedido.id_pedido = item_pedido.id_pedido
-- Intersec de pedido e item pedido através da chave id pedido

SELECT pedido.id_pedido, cliente.id_cliente, cliente.nome, cliente.sobrenome 
FROM matriz.tb_cliente cliente LEFT JOIN matriz.tb_pedido pedido 
ON pedido.id_cliente = cliente.id_cliente 
-- Pega todo o conjunto Left/A + intersec

SELECT pedido.id_pedido, cliente.id_cliente, cliente.nome, cliente.sobrenome 
FROM matriz.tb_cliente cliente RIGHT JOIN matriz.tb_pedido pedido 
ON pedido.id_cliente = cliente.id_cliente
-- Pega todo conjunto Right/B + intersec

SELECT cliente.id_cliente, cliente.nome,  
SUM(i.preco_venda * item_pedido.quantidade) AS Valor_Total
FROM matriz.tb_pedido pedido
INNER JOIN matriz.tb_item_pedido item_pedido ON pedido.id_pedido = item_pedido.id_pedido
INNER JOIN matriz.tb_cliente cliente ON pedido.id_cliente = cliente.id_cliente 
INNER JOIN matriz.tb_item i ON item_pedido.id_item = i.id_item 
GROUP BY cliente.id_cliente

-- Teste
select * from matriz.tb_pedido pedido inner join matriz.tb_item_pedido item_pedido on pedido.id_pedido = item_pedido.id_pedido
inner join matriz.tb_cliente cliente on pedido.id_cliente = cliente.id_cliente
inner join matriz.tb_item i on item_pedido.id_item = i.id_item

select * from matriz.tb_pedido
select * from matriz.tb_item_pedido
select * from matriz.tb_item
--

CREATE OR REPLACE VIEW lista_cliente_valores AS
SELECT c.id_cliente, c.nome,  
SUM(i.preco_venda * it.quantidade) AS Valor_Total
FROM matriz.tb_pedido p 
INNER JOIN matriz.tb_item_pedido it ON p.id_pedido = it.id_pedido
INNER JOIN matriz.tb_cliente c ON p.id_cliente = c.id_cliente 
INNER JOIN matriz.tb_item i ON it.id_item = i.id_item GROUP BY c.id_cliente -- Cria uma view.

SELECT * FROM lista_cliente_valores; -- Chama a view

