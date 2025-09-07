-- 1: Listar as compras dos clientes que moram no estado de São Paulo
SELECT cliente.nome as cliente, item.ds_item as item, pedido.id_pedido
FROM matriz.tb_cliente cliente, matriz.tb_pedido pedido, matriz.tb_item item
WHERE cliente.id_cliente = pedido.id_cliente
AND cliente.estado = 'SP';

-- 2: Listar os produtos que são mais consumidos
select item.ds_item as mais_consumidos from matriz.tb_item item 
where item.id_item in
(select pedido.id_item from matriz.tb_item_pedido pedido
where pedido.quantidade = (select max(quantidade) from matriz.tb_item_pedido));

-- 3: Listar todos os produtos que foram comprados
select item.ds_item as itens_comprados from matriz.tb_item item
where item.id_item in
(select pedido.id_item from matriz.tb_item_pedido pedido);

