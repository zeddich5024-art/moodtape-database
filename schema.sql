--create database 
--CREATE DATABASE moodtape
--travailler dedans
USE moodtape;
-- create table playlist
--
-- CREATE table playlist( id INT AUTO_INCREMENT PRIMARY KEY,
-- nom VARCHAR(50) NOT NULL, 
-- pseudo VARCHAR(50) NOT NULL, 
-- mood enum("study","gym","chill","road_trip","party"), 
-- type BOOLEAN DEFAULT TRUE, 
-- date date DEFAULT (CURRENT_DATE) );

-- create table morceaux
-- CREATE table morceaux( id INT AUTO_INCREMENT PRIMARY KEY, 
-- title VARCHAR(50) NOT NULL, 
-- artiste VARCHAR(50) NOT NULL, 
-- playlist_id INT NOT NULL, 
-- genre VARCHAR(50) NOT NULL, 
-- duree INT NOT NULL CHECK (duree > 0), 
-- annee_sortie date, 
-- nmb_ecoutes INT DEFAULT 0 CHECK (nmb_ecoutes >=0), 
-- date_ajout date DEFAULT (CURRENT_DATE), 
-- FOREIGN KEY (playlist_id) REFERENCES playlist(id) ON DELETE CASCADE 
-- );



