-- Lab 6 : Jointures, vues et sous-requetes
-- Creation de la base universitaire

CREATE DATABASE universite_lab6;
USE universite_lab6;

-- Table des etudiants
CREATE TABLE ETUDIANT (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL
);

-- Table des professeurs
CREATE TABLE PROFESSEUR (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    departement VARCHAR(50) NOT NULL
);

-- Table des cours
CREATE TABLE COURS (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    credits INT NOT NULL
);

-- Association entre les cours et les professeurs
CREATE TABLE ENSEIGNEMENT (
    cours_id INT,
    professeur_id INT,
    annee INT,
    PRIMARY KEY (cours_id, professeur_id),
    FOREIGN KEY (cours_id) REFERENCES COURS(id),
    FOREIGN KEY (professeur_id) REFERENCES PROFESSEUR(id)
);

-- Inscription des etudiants aux cours
CREATE TABLE INSCRIPTION (
    etudiant_id INT,
    cours_id INT,
    note DECIMAL(3,1),
    PRIMARY KEY (etudiant_id, cours_id),
    FOREIGN KEY (etudiant_id) REFERENCES ETUDIANT(id),
    FOREIGN KEY (cours_id) REFERENCES COURS(id)
);

-- Verification de la structure
SHOW TABLES;
DESCRIBE INSCRIPTION;
DESCRIBE ENSEIGNEMENT;
-- Insertion des etudiants

INSERT INTO ETUDIANT (nom, email) VALUES
('Aya Benali', 'aya@example.com'),
('Lina Amrani', 'lina@example.com'),
('Omar Alaoui', 'omar@example.com'),
('Yasmine Idrissi', 'yasmine@example.com'),
('Adam Berrada', 'adam@example.com'),
('Salma Tahiri', 'salma@example.com'),
('Anas Naciri', 'anas@example.com'),
('Meryem Fassi', 'meryem@example.com');

-- Insertion des professeurs

INSERT INTO PROFESSEUR (nom, email, departement) VALUES
('Karim Mansouri', 'karim@example.com', 'Informatique'),
('Nadia Alami', 'nadia@example.com', 'Mathematiques'),
('Samir Rami', 'samir@example.com', 'Informatique'),
('Imane Sabri', 'imane@example.com', 'Physique'),
('Amine Tazi', 'amine@example.com', 'Informatique');

-- Insertion des modules

INSERT INTO COURS (titre, code, credits) VALUES
('Bases de donnees', 'BD101', 5),
('Algebre lineaire', 'ALG201', 4),
('Structures de donnees', 'SD301', 6),
('Systemes exploitation', 'SE401', 5),
('Architecture des ordinateurs', 'ARCH501', 4),
('Programmation Python', 'PY601', 3);

-- Affectation des professeurs aux modules

INSERT INTO ENSEIGNEMENT (cours_id, professeur_id, annee) VALUES
(1, 1, 2026),
(2, 2, 2026),
(3, 3, 2026),
(4, 1, 2026),
(5, 4, 2026);

-- Inscriptions et notes des etudiants

INSERT INTO INSCRIPTION (etudiant_id, cours_id, note) VALUES
(1, 1, 17.5),
(1, 2, 15.0),
(1, 3, 18.0),
(1, 4, 16.0),
(2, 1, 14.5),
(2, 2, 16.0),
(2, 3, 13.5),
(3, 1, 10.0),
(3, 3, 12.5),
(3, 4, 11.0),
(4, 1, 18.5),
(4, 2, 17.0),
(4, 5, 16.5),
(5, 2, 9.5),
(5, 3, 12.0),
(5, 4, 14.0),
(6, 1, 16.0),
(6, 3, 17.0),
(6, 5, 15.5),
(7, 2, 13.0),
(7, 4, 14.5),
(7, 5, NULL);

-- Verification des donnees

SELECT * FROM ETUDIANT;
SELECT * FROM PROFESSEUR;
SELECT * FROM COURS;
SELECT * FROM ENSEIGNEMENT;
SELECT * FROM INSCRIPTION;