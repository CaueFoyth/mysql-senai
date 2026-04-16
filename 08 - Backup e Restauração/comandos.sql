mysqldump -u root -p biblioteca > biblioteca_backup.sql

mysqldump -u root -p biblioteca livros autores > biblioteca_backup.sql

mysqldump -u root -p --all-databases > backup_total.sql

mysqlbinlog binlog.000001 | mysql -u root -p

mysql -u root -p biblioteca < biblioteca_backup.sql

mysql -u root -p < backup_total.sql

SELECT * INTO OUTFILE '/var/lib/mysql-files/clientes.csv'
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n' 
FROM clientes;

LOAD DATA INFILE '/var/lib/mysql-files/clientes.csv' 
INTO TABLE clientes 
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"' 
LINES TERMINATED BY '\n';

0 2 * * * /usr/bin/mysqldump -u root -psenha biblioteca > /backups/biblioteca_backup_$(date +\%F).sql

scp /backups/biblioteca_backup.sql usuario@servidor_teste:/tmp/
mysql -u root -p biblioteca_teste < /tmp/biblioteca_backup.sql
