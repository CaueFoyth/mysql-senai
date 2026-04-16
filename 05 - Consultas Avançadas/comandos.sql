SELECT c.nome, p.valor 
FROM clientes c 
INNER JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome, p.valor 
FROM clientes c 
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT p.id_pedido, p.valor, c.nome 
FROM clientes c 
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT c.nome, p.valor 
FROM clientes c 
LEFT JOIN pedidos p ON c.id_cliente = p.id_cliente
UNION
SELECT c.nome, p.valor 
FROM clientes c 
RIGHT JOIN pedidos p ON c.id_cliente = p.id_cliente;

SELECT nome 
FROM clientes 
WHERE id_cliente = (SELECT id_cliente FROM pedidos ORDER BY valor DESC LIMIT 1);

INSERT INTO pedidos (id_cliente, valor) 
VALUES ((SELECT id_cliente FROM (SELECT id_cliente FROM pedidos ORDER BY valor DESC LIMIT 1) AS temp), 150.00);

SELECT c.nome, 
       (SELECT SUM(p.valor) FROM pedidos p WHERE p.id_cliente = c.id_cliente) AS total_pedidos
FROM clientes c;

SELECT COUNT(*) FROM pedidos;

SELECT c.nome, SUM(p.valor) AS total_vendido 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente 
GROUP BY c.nome;

SELECT c.nome, SUM(p.valor) AS total_vendido 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente 
GROUP BY c.nome 
HAVING SUM(p.valor) > 200;
