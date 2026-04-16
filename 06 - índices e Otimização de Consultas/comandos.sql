CREATE INDEX idx_nome ON clientes(nome);

CREATE UNIQUE INDEX idx_email_unico ON clientes(email);

CREATE INDEX idx_nome_cidade ON clientes(nome, cidade);

EXPLAIN SELECT c.nome, p.id_pedido 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente;

CREATE INDEX idx_pedidos_cliente ON pedidos(id_cliente);

SELECT c.nome, p.id_pedido 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente;

EXPLAIN SELECT * FROM clientes IGNORE INDEX (idx_nome) WHERE nome = 'Maria';

EXPLAIN SELECT * FROM clientes WHERE nome = 'Maria';

SELECT * FROM clientes ORDER BY nome LIMIT 5;

SELECT * FROM clientes WHERE nome = 'Maria';

CREATE INDEX idx_categoria ON produtos(categoria);
CREATE INDEX idx_preco ON produtos(preco);

EXPLAIN SELECT c.nome, SUM(p.valor) 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente 
WHERE c.cidade = 'São Paulo' AND p.data_pedido > '2023-01-01' 
GROUP BY c.nome;
