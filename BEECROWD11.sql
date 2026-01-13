CREATE DATABASE BEECROWD11;

USE BEECROWD11;

CREATE TABLE movies (
	id INT PRIMARY KEY,
    nome VARCHAR(100),
    id_prices VARCHAR(100)
    );

INSERT INTO movies(id, nome, id_prices) VALUES 
(1,'Batman',3),
(2,'The Battle of the Dark River',3),
(3,'White Duck',5),
(4,'Breaking Barriers',4),
(5,'The Two Hours',2);

CREATE TABLE prices (
	id INT PRIMARY KEY,
    categoria VARCHAR(100),
    valor DECIMAL(10, 2)
    );
    
INSERT INTO prices (id, categoria, valor) VALUES
(1,'Releases',3.50),
(2,'Bronze Seal',2.00),
(3,'Silver Seal',2.50),
(4,'Gold Seal',3.00),
(5,'Promotion',1.50);

SELECT movies.id, movies.nome
FROM movies 
INNER JOIN prices  ON movies.id_prices = prices.id
WHERE prices.categoria = 'Promotion';
