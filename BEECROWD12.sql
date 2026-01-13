CREATE DATABASE BEECROWD12;

USE BEECROWD12;

CREATE TABLE customers (
	id INT PRIMARY KEY,
    nome VARCHAR(100)
);

INSERT INTO customers(id, nome) VALUES 
(1,'Giovanna G. Oliveira'),
(2,'Kauã Azevedo Ribeiro'),
(3,'Rebeca Barbosa Santos'),
(4,'Sarah Carvalho Correia'),
(5,'João Almeida Lima'),
(6,'Diogo Melo Dias');

CREATE TABLE rentals (
	id INT PRIMARY KEY,
    rentals_date VARCHAR(100),
    id_customers INT
); 

INSERT INTO rentals(id, rentals_date, id_customers) VALUES 
(1,2016-09-10, 3),
(2,2016-02-09, 1),
(3,2016-02-08, 4),
(4,2016-02-09, 2),
(5,2016-02-03,6),
(6,2016-04-04, 4);

SELECT customers.nome, rentals.rentals_date
FROM customers 
INNER JOIN rentals  ON rentals.id_customers = customers.id
WHERE rentals.rentals_date >= '2016-09-01'
  AND rentals.rentals_date < '2016-10-01';