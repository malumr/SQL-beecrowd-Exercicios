CREATE DATABASE BEECROWD9;

USE BEECROWD9;

CREATE TABLE products(
	id INT PRIMARY KEY,
    nome VARCHAR(100),
    price DECIMAL(10, 2)
);

INSERT INTO products(id, nome, price) VALUES
  (1,'Two-doors wardrobe',800),
  (2,'Dining table', 560),
  (3,'Towel holder',25.50),
  (4,'Computer desk',320.50),
  (5,'Chair',210.64),
  (6,'Single bed',460);
  
SELECT ROUND(AVG(price), 2) AS average_price
FROM products

