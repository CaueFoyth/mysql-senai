CREATE TABLE funcionarios (
    id_funcionario INT PRIMARY KEY,
    nome VARCHAR(255),
    email VARCHAR(255),
    cargo VARCHAR(255)
);

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) VALUES (1, 'João', 'joao@email.com', 'Analista');
INSERT INTO funcionarios (id_funcionario, nome, email, cargo) VALUES (2, 'Maria', 'maria@email.com', 'Desenvolvedora');
INSERT INTO funcionarios (id_funcionario, nome, email, cargo) VALUES (3, 'Pedro', 'pedro@email.com', 'Gerente');

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) VALUES 
(4, 'Ana', 'ana@email.com', 'Analista'),
(5, 'Carlos', 'carlos@email.com', 'Desenvolvedor'),
(6, 'Paula', 'paula@email.com', 'Designer'),
(7, 'Lucas', 'lucas@email.com', 'Analista'),
(8, 'Fernanda', 'fernanda@email.com', 'Gerente');

ALTER TABLE funcionarios ADD COLUMN cidade VARCHAR(255) DEFAULT 'Não Informado';

INSERT INTO funcionarios (id_funcionario, nome, email, cargo) VALUES (9, 'Roberto', 'roberto@email.com', 'Analista');

SELECT * FROM funcionarios WHERE cargo = 'Analista';

SELECT * FROM funcionarios ORDER BY nome ASC;

SELECT * FROM funcionarios LIMIT 3;

SELECT DISTINCT cidade FROM funcionarios;

SELECT cargo, COUNT(*) FROM funcionarios GROUP BY cargo;

UPDATE funcionarios SET cargo = 'Coordenador' WHERE nome = 'João';

DELETE FROM funcionarios WHERE cargo = 'Analista';
