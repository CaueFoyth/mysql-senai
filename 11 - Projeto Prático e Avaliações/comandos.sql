CREATE DATABASE IF NOT EXISTS sistema_vendas;
USE sistema_vendas;

CREATE TABLE clientes (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE produtos (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL DEFAULT 0
);

CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    data_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_pedidos_cliente FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE RESTRICT ON UPDATE CASCADE
);

CREATE TABLE pedido_produto (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT fk_pp_pedido FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pp_produto FOREIGN KEY (id_produto) REFERENCES produtos(id_produto) ON DELETE RESTRICT ON UPDATE CASCADE
);

SELECT c.nome AS cliente, pe.data_pedido, pr.nome AS produto, pp.quantidade 
FROM pedidos pe
JOIN clientes c ON pe.id_cliente = c.id_cliente
JOIN pedido_produto pp ON pe.id_pedido = pp.id_pedido
JOIN produtos pr ON pp.id_produto = pr.id_produto;

SELECT nome 
FROM produtos 
WHERE id_produto IN (
    SELECT id_produto 
    FROM pedido_produto 
    GROUP BY id_produto 
    ORDER BY SUM(quantidade) DESC
);

DELIMITER //
CREATE PROCEDURE registrar_pedido (
    IN p_id_cliente INT,
    IN p_id_produto INT,
    IN p_quantidade INT
)
BEGIN
    DECLARE v_estoque INT;
    DECLARE v_id_pedido INT;
    
    START TRANSACTION;
    
    SELECT estoque INTO v_estoque FROM produtos WHERE id_produto = p_id_produto FOR UPDATE;
    
    IF v_estoque < p_quantidade THEN
        ROLLBACK;
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Estoque insuficiente para registrar este pedido. Negócio bloqueado e desfeito!';
    ELSE
        INSERT INTO pedidos (id_cliente, data_pedido) VALUES (p_id_cliente, NOW());
        SET v_id_pedido = LAST_INSERT_ID();
        
        INSERT INTO pedido_produto (id_pedido, id_produto, quantidade) VALUES (v_id_pedido, p_id_produto, p_quantidade);
        
        UPDATE produtos SET estoque = estoque - p_quantidade WHERE id_produto = p_id_produto;
        
        COMMIT;
    END IF;
END //
DELIMITER ;

CREATE INDEX idx_data_pedido ON pedidos(data_pedido);
CREATE INDEX idx_cliente_id_pedidos ON pedidos(id_cliente);

EXPLAIN SELECT c.nome, pe.data_pedido, pr.nome, pp.quantidade 
FROM pedidos pe
JOIN clientes c ON pe.id_cliente = c.id_cliente
JOIN pedido_produto pp ON pe.id_pedido = pp.id_pedido
JOIN produtos pr ON pp.id_produto = pr.id_produto;
