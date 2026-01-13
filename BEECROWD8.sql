CREATE DATABASE BEECROWD8;

USE BEECROWD8;


CREATE TABLE products (
	id INT PRIMARY KEY,
    nome VARCHAR(100),
    amount INT,
    id_categories VARCHAR(100)
);
    
INSERT INTO products(id, nome, amount, id_categories) VALUES
  (1,'Two-doors wardrobe',100,1),
  (2,'Dining table', 1000,3),
  (3,'Towel holder',10000, 4),
  (4,'Computer desk',350,2),
  (5,'Chair',3000,4),
  (6,'Single bed',750,1);
  
  CREATE TABLE categories (
	id INT PRIMARY KEY,
    nome VARCHAR(100)
);

INSERT INTO categories(id, nome) VALUES 
(1,'wood'),
(2,'luxury'),
(3,'vintage'),
(4,'modern'),
(5,'super luxury');

SELECT categories.nome, SUM(products.amount) AS total_amount
FROM categories 
INNER JOIN products  ON categories.id = products.id_categories
GROUP BY categories.nome;
