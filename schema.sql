DROP DATABASE IF EXISTS skillnest_db;

CREATE DATABASE skillnest_db;

USE skillnest_db;

CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL UNIQUE,
    description TEXT DEFAULT NULL,
    date_creation DATE DEFAULT (CURRENT_DATE)
);

CREATE TABLE IF NOT EXISTS courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    titre VARCHAR(150) NOT NULL,
    description VARCHAR(255) DEFAULT NULL,
    formateur VARCHAR(100) NOT NULL,
    niveau VARCHAR(48) DEFAULT "debutant" CHECK (niveau IN ("debutant", "intermediaire", "avance")),
    langue VARCHAR(48) DEFAULT "fr" CHECK (langue IN ("fr", "ar", "en")),
    hours INT DEFAULT 0 CHECK (hours >= 0),
    CONSTRAINT custom_rules
        FOREIGN KEY (category_id) 
        REFERENCES categories(id)
        ON DELETE RESTRICT
        ON UPDATE CASCADE
);

ALTER TABLE courses
ADD COLUMN prix DECIMAL(12,2) DEFAULT 0.00 CHECK (prix >= 0),
ADD COLUMN note DECIMAL(2,1) DEFAULT 0.0 CHECK (note >= 0 AND note <= 5),
ADD COLUMN members INT DEFAULT 0 CHECK (members >= 0),
ADD COLUMN status VARCHAR(48) DEFAULT 'brouillon' CHECK (status IN ('brouillon', 'publie')),
ADD COLUMN date_publication DATE DEFAULT NULL;

DESCRIBE categories;
DESCRIBE courses;