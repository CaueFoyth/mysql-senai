CREATE USER 'usuario_local'@'localhost' IDENTIFIED BY 'SenhaLocal#123';

CREATE USER 'usuario_remoto'@'%' IDENTIFIED BY 'SenhaRemota#123';

ALTER USER 'usuario_local'@'localhost' IDENTIFIED BY 'P@ssw0rdF0rce!2026_Xz';

DROP USER 'usuario_remoto'@'%';

GRANT SELECT ON clientes TO 'usuario_local'@'localhost';

CREATE USER 'admin_user'@'localhost' IDENTIFIED BY 'AdminP0w3r$!_88';

GRANT ALL PRIVILEGES ON loja.* TO 'admin_user'@'localhost';

REVOKE SELECT ON clientes FROM 'usuario_local'@'localhost';

CREATE USER 'usuario_servidor'@'localhost' IDENTIFIED BY 'Servid0rS3c!A';

CREATE USER 'relatorio_user'@'localhost' IDENTIFIED BY 'R3lat0ri0$';

GRANT SELECT ON relatorios TO 'relatorio_user'@'localhost';

SELECT user, host FROM mysql.user;

SHOW GRANTS FOR 'usuario_local'@'localhost';

SET GLOBAL validate_password.policy = STRONG;

ALTER USER 'usuario_local'@'localhost' PASSWORD EXPIRE INTERVAL 90 DAY;

CREATE USER 'leitor_prod'@'%' IDENTIFIED BY 'Leit0r!_Pr0d99;';

GRANT SELECT ON banco_producao.* TO 'leitor_prod'@'%';

CREATE USER 'editor_prod'@'%' IDENTIFIED BY 'Ed1t0r#Prod_1;';

GRANT INSERT, UPDATE, DELETE ON banco_producao.* TO 'editor_prod'@'%';
