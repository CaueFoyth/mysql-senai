DROP TABLE IF EXISTS pedido_produto;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS produtos;
DROP TABLE IF EXISTS perfis;
DROP TABLE IF EXISTS aluno_curso;
DROP TABLE IF EXISTS alunos;
DROP TABLE IF EXISTS cursos;
DROP TABLE IF EXISTS clientes;

CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY,
    nome VARCHAR(255)
);

CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY,
    id_cliente INT,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente) ON DELETE CASCADE ON UPDATE CASCADE
);

INSERT INTO clientes (id_cliente, nome) VALUES
(1, 'Alice'), (2, 'Bruno'), (3, 'Carla'), (4, 'Daniel'), (5, 'Elisa'),
(6, 'Felipe'), (7, 'Gisele'), (8, 'Henrique'), (9, 'Isabela'), (10, 'João');

INSERT INTO pedidos (id_pedido, id_cliente) VALUES
(1, 1), (2, 1), (3, 2), (4, 2), (5, 3), (6, 4), (7, 5), (8, 6), (9, 7), (10, 8);

SELECT * FROM pedidos WHERE id_cliente = 1;

CREATE TABLE produtos (
    id_produto INT PRIMARY KEY,
    nome VARCHAR(255),
    preco DECIMAL(10, 2)
);

CREATE TABLE pedido_produto (
    id_pedido INT,
    id_produto INT,
    quantidade INT,
    PRIMARY KEY (id_pedido, id_produto),
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido) ON DELETE CASCADE,
    FOREIGN KEY (id_produto) REFERENCES produtos(id_produto) ON DELETE CASCADE
);

INSERT INTO produtos (id_produto, nome, preco) VALUES (1, 'Teclado', 150.00), (2, 'Monitor', 800.00);
INSERT INTO pedido_produto (id_pedido, id_produto, quantidade) VALUES (1, 1, 2), (1, 2, 1);

SELECT pr.nome FROM pedido_produto pp JOIN produtos pr ON pp.id_produto = pr.id_produto WHERE pp.id_pedido = 1;

SELECT c.nome, pr.nome, pp.quantidade 
FROM clientes c 
JOIN pedidos p ON c.id_cliente = p.id_cliente 
JOIN pedido_produto pp ON p.id_pedido = pp.id_pedido 
JOIN produtos pr ON pp.id_produto = pr.id_produto;

DELETE FROM clientes WHERE id_cliente = 2;
SELECT * FROM pedidos;

UPDATE clientes SET id_cliente = 99 WHERE id_cliente = 3;
SELECT * FROM pedidos;

CREATE TABLE perfis (
    id_perfil INT PRIMARY KEY,
    id_cliente INT UNIQUE,
    biografia VARCHAR(255),
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

INSERT INTO perfis (id_perfil, id_cliente, biografia) VALUES (1, 1, 'Perfil da Alice');

CREATE TABLE alunos (
    id_aluno INT PRIMARY KEY,
    nome VARCHAR(255)
);

CREATE TABLE cursos (
    id_curso INT PRIMARY KEY,
    titulo VARCHAR(255)
);

CREATE TABLE aluno_curso (
    id_aluno INT,
    id_curso INT,
    PRIMARY KEY (id_aluno, id_curso),
    FOREIGN KEY (id_aluno) REFERENCES alunos(id_aluno),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

INSERT INTO alunos (id_aluno, nome) VALUES (1, 'Marta'), (2, 'José');
INSERT INTO cursos (id_curso, titulo) VALUES (1, 'Inglês'), (2, 'Espanhol');
INSERT INTO aluno_curso (id_aluno, id_curso) VALUES (1, 1), (1, 2), (2, 1);

SELECT p.id_pedido 
FROM pedidos p 
JOIN pedido_produto pp ON p.id_pedido = pp.id_pedido 
WHERE pp.id_produto = 1;
