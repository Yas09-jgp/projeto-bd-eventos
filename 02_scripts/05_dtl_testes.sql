USE Eventos;

-- TESTES

-- ver os triggers
SHOW TRIGGERS FROM Eventos;

-- estoque do lote 1 antes
SELECT id_lote, tipo_lote, quantidade_disponivel FROM Lotes WHERE id_lote = 1;

-- compra 2 ingressos do lote 1 no pedido 5
CALL sp_registrar_item_pedido(5, 1, 2);

-- estoque do lote 1 depois
SELECT id_lote, tipo_lote, quantidade_disponivel FROM Lotes WHERE id_lote = 1;

-- valor do pedido 5
SELECT id_pedido, valor_total, taxa_servico, status_pedido FROM Pedidos WHERE id_pedido = 5;

-- teste de erro: lote 16 fora do prazo
CALL sp_registrar_item_pedido(5, 16, 1);

-- cancela o pedido 5
CALL sp_cancelar_pedido(5);

-- estoque depois do cancelamento
SELECT id_lote, tipo_lote, quantidade_disponivel FROM Lotes WHERE id_lote IN (1, 11);

-- status do pedido 5
SELECT id_pedido, status_pedido FROM Pedidos WHERE id_pedido = 5;

-- muda o preco do lote 1
UPDATE Lotes SET preco_unitario = 90.00 WHERE id_lote = 1;

-- log da alteracao de preco
SELECT * FROM Log_alteracao_preco;

