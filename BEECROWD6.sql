CREATE DATABASE BEECROWD6;

USE BEECROWD6;

CREATE TABLE providers (
	id INT PRIMARY KEY,
    nome VARCHAR(100),
	city VARCHAR(100)
    );
    
INSERT INTO providers (id, nome, city) VALUES
(1,'Henrique','Rio de Janeiro'),
(2,'Marcelo Augusto','Belo Horizonte'),
(3,'Caroline Silva', 'Salvador'),
(4,'Guilerme Staff','Porto Alegre'),
(5,'Isabela Moraes','Curitiba'),
(6,'Francisco Accerr','São Paulo');
 
SELECT DISTINCT city 
FROM providers
ORDER BY city ASC;
