SELECT CONCAT(nome, '_', id_cliente) AS identificador FROM clientes;

SELECT SUBSTRING(nome, 1, 3) FROM produtos;

SELECT UPPER(nome) FROM clientes;

SELECT DATE_FORMAT(NOW(), '%d/%m/%Y %H:%i:%s') AS data_hora_atual;

SELECT DATEDIFF(NOW(), data_pedido) AS dias_passados FROM pedidos;

SELECT ROUND(preco, 2) FROM produtos;

SELECT FLOOR(total_vendas), CEIL(total_vendas) FROM faturamento;

DELIMITER //
CREATE PROCEDURE inserir_pedido(IN p_id_cliente INT, IN p_data_pedido DATE)
BEGIN
    INSERT INTO pedidos (id_cliente, data_pedido) VALUES (p_id_cliente, p_data_pedido);
END //
DELIMITER ;

CALL inserir_pedido(1, '2026-08-25');

DELIMITER //
CREATE FUNCTION calcular_com_desconto(valor DECIMAL(10,2), desconto DECIMAL(5,2))
RETURNS DECIMAL(10,2)
DETERMINISTIC
BEGIN
    RETURN valor - (valor * (desconto / 100));
END //
DELIMITER ;

SELECT id_pedido, calcular_com_desconto(total, 10.00) FROM pedidos;
