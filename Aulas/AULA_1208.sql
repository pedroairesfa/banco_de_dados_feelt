-- Aula 12/08/2024

SELECT avg(preco_venda) FROM matriz.tb_item; -- Media
SELECT max(preco_venda) FROM matriz.tb_item;
SELECT min(preco_venda) FROM matriz.tb_item;
SELECT *FROM matriz.tb_item;

SELECT CAST(avg(preco_venda) AS NUMERIC(7,3)) AS "MEDIA" FROM matriz.tb_item;
SELECT CAST(avg(preco_venda) AS NUMERIC(8,2)) AS "MEDIA" FROM matriz.tb_item; -- Oito dígitos totais com 2 decimais

SELECT preco_venda FROM matriz.tb_item;
SELECT SUM(preco_venda) FROM matriz.tb_item;

-- Selecionar os produtos que estão abaixo da media do preço de venda
SELECT id_item, ds_item, preco_venda FROM matriz.tb_item
WHERE matriz.tb_item.preco_venda <= (SELECT avg(preco_venda) FROM matriz.tb_item);

-- Selecionar os produtos que estão acima da media do preço de venda
SELECT id_item, ds_item, preco_venda FROM matriz.tb_item
WHERE matriz.tb_item.preco_venda >= (SELECT avg(preco_venda) FROM matriz.tb_item);

-- Obter todos os produtos em que o preco de custo esteja acima do preço de custo médio, 
-- e o preço de venda seja inferior ao preço médio de venda
SELECT id_item, ds_item, preco_venda FROM matriz.tb_item
WHERE matriz.tb_item.preco_venda <= (SELECT avg(preco_venda) FROM matriz.tb_item)
AND matriz.tb_item.preco_custo > (SELECT AVG(preco_custo) FROM matriz.tb_item);

-- Recuperar todas as encomendas do cliente cujo o nome é Anna
SELECT * FROM matriz.tb_pedido WHERE matriz.tb_pedido.id_cliente = 
(SELECT id_cliente FROM matriz.tb_cliente WHERE nome = 'Anna');

-- Utilizando alias para fazer o último (achei uma merda e no próx. exemplo deixei de achar uma merda)
SELECT pedido.id_pedido , pedido.id_cliente, pedido.valor FROM matriz.tb_pedido pedido 
WHERE pedido.id_cliente = ( SELECT cliente.id_cliente FROM matriz.tb_cliente cliente WHERE cliente.nome = 'Anna')

-- Selecionar o nome e o sobrenome do cliente que fez o pedido
SELECT * FROM matriz.tb_pedido pedido,
(SELECT cliente.id_cliente, cliente.nome, cliente.sobrenome FROM matriz.tb_cliente cliente) cliente 
-- Notar a virgula que indica dois selects 'juntos'
-- Aqui o parentêses representa um escopo diferente (subquerry), o primeiro 'cliente' deixa de existir 
-- e 'cliente' passa a ser um alias do que foi selecionado nos parentêses
WHERE pedido.id_cliente = cliente.id_cliente

-- Similar ao anterior
SELECT cliente.id_cliente, cliente.nome, cliente.sobrenome, pedido.id_pedido, pedido.dt_compra, pedido.valor
FROM matriz.tb_pedido pedido, matriz.tb_cliente cliente
WHERE cliente.id_cliente = pedido.id_cliente

SELECT * FROM matriz.tb_pedido;

-- Recuperar os itens dos pedidos, decricao dos produtos e o valor de cada item
SELECT ip.id_pedido, ip.id_item, i.ds_item, ip.quantidade, i.preco_venda, 
ip.quantidade * i.preco_venda AS "Total_Item"
FROM matriz.tb_item_pedido ip, matriz.tb_item i WHERE ip.id_item = i.id_item

SELECT cliente.id_cliente, cliente.nome, cliente.sobrenome, pedido.id_pedido, 
pedido.dt_compra, pedido.valor FROM matriz.tb_pedido pedido, matriz.tb_cliente cliente 
WHERE cliente.id_cliente = pedido.id_cliente 

SELECT * FROM matriz.tb_item_pedido;