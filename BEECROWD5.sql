CREATE DATABASE BEECROWD5;

USE BEECROWD5;

CREATE TABLE products (
	id INT PRIMARY KEY,
    nome VARCHAR(100),
    id_categories VARCHAR(100)
    );
    
    INSERT INTO products(id, nome, id_categories) VALUES 
    (1,'lampshade',4),
    (2,'Table for painting',9),
    (3,'Notebook desk',9),
    (4,'Computer desk',6),
    (5,'Chair',9),
    (6,'Home alarm',4);
    
CREATE TABLE categories (
	id INT PRIMARY KEY,
    nome VARCHAR(100)
);

INSERT INTO categories(id, nome) VALUES 
(1,'Old stock'),
(2,'New stock'),
(3,'Modern'),
(4,'Commercial'),
(5,'recyclable'),
(6,'Executive'),
(7,'Superior'),
(8,'Wood'),
(9,'Super luxury'),
(10,'Vintage');

SELECT products.id, products.nome
FROM products 
INNER JOIN categories  ON products.id_categories = categories.id
WHERE LOWER(categories.nome) LIKE 'super%';