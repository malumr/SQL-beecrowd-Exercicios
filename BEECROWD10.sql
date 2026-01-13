CREATE DATABASE BEECROWD10;

USE BEECROWD10;

CREATE TABLE movies (
	id INT PRIMARY KEY,
    nome VARCHAR(100),
    id_genres VARCHAR(100)
    );
    
   INSERT INTO movies(id, nome, id_genres) VALUES 
    (1,'Batman',3),
    (2,'The Battle of the Dark River',3),
    (3,'White Duck',1),
    (4,'Breaking Barriers',4),
    (5,'The Two Hours',2);

CREATE TABLE genres (
	id INT PRIMARY KEY,
    descricao VARCHAR(100)
    );
    
INSERT INTO genres (id,descricao) VALUES
(1,'Animation'),
(2,'Horror'),
(3,'Action'),
(4,'Drama'),
(5,'Comedy');

SELECT movies.id, movies.nome
FROM movies 
INNER JOIN genres  ON movies.id_genres = genres.id
WHERE LOWER(genres.descricao) = 'action';

