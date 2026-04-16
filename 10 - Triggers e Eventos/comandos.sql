DELIMITER //
CREATE TRIGGER trg_valida_estoque BEFORE INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;
    SELECT quantidade_estoque INTO estoque_atual FROM produtos WHERE id_produto = NEW.id_produto;
    IF NEW.quantidade > estoque_atual THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantidade solicitada bloqueada: limite do estoque ultrapassado.';
    END IF;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_atualiza_estoque AFTER INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    UPDATE produtos SET quantidade_estoque = quantidade_estoque - NEW.quantidade WHERE id_produto = NEW.id_produto;
END //
DELIMITER ;

DELIMITER //
CREATE TRIGGER trg_log_exclusao_cliente AFTER DELETE ON clientes
FOR EACH ROW
BEGIN
    INSERT INTO log_acoes (acao, data_hora, id_registro) VALUES ('DELECAO', NOW(), OLD.id_cliente);
END //
DELIMITER ;

DROP TRIGGER IF EXISTS trg_log_exclusao_cliente;

CREATE EVENT evt_limpeza_logs
ON SCHEDULE EVERY 1 DAY STARTS '2026-04-15 23:59:00'
DO
    DELETE FROM log_acoes WHERE data_hora < NOW() - INTERVAL 60 DAY;

CREATE EVENT evt_relatorio_mensal
ON SCHEDULE EVERY 1 MONTH STARTS '2026-05-01 00:00:00'
DO
    INSERT INTO relatorios (data_geracao, total_vendas)
    SELECT NOW(), SUM(valor) FROM pedidos WHERE MONTH(data_pedido) = MONTH(NOW() - INTERVAL 1 MONTH) AND YEAR(data_pedido) = YEAR(NOW() - INTERVAL 1 MONTH);

SET GLOBAL event_scheduler = ON;

SHOW VARIABLES LIKE 'event_scheduler';

DROP TRIGGER IF EXISTS trg_valida_estoque;

DELIMITER //
CREATE TRIGGER trg_valida_estoque BEFORE INSERT ON pedido_produto
FOR EACH ROW
BEGIN
    DECLARE estoque_atual INT;
    DECLARE produto_liberado BOOLEAN;
    SELECT quantidade_estoque, ativo INTO estoque_atual, produto_liberado FROM produtos WHERE id_produto = NEW.id_produto;
    
    IF produto_liberado = FALSE THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Produto bloqueado: fora de linha ou inativo.';
    END IF;

    IF NEW.quantidade > estoque_atual THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quantidade bloqueada: limite de estoque no CD estourado.';
    END IF;
END //
DELIMITER ;

CREATE INDEX idx_pesquisa_rapida_produto ON produtos(id_produto);
