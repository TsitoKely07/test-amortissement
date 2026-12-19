CREATE DATABASE ordinateur;

CREATE TABLE marque (
    id_marque SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE modele (
    id_modele SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL,
    id_marque INT NOT NULL REFERENCES marque(id_marque)
);

CREATE TABLE ordinateur (
    id_ordinateur SERIAL PRIMARY KEY,
    id_modele INT NOT NULL REFERENCES modele(id_modele),
    ram INT NOT NULL,
    processeur VARCHAR(50),
    stockage INT NOT NULL
);

CREATE TABLE utilisateur (
    id_utilisateur SERIAL PRIMARY KEY,
    nom_utilisateur VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    mot_de_passe VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'user'
);

CREATE TABLE etat (
    id_etat SERIAL PRIMARY KEY,
    libelle VARCHAR(50) NOT NULL UNIQUE
);

CREATE TABLE type_panne (
    id_panne SERIAL PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE ordinateur_etat (
    id SERIAL PRIMARY KEY,
    id_ordinateur INT NOT NULL REFERENCES ordinateur(id_ordinateur),
    id_etat INT NOT NULL REFERENCES etat(id_etat),
    id_panne INT NOT NULL REFERENCES type_panne(id_panne),
    date_changement TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    observations VARCHAR(255)
);

INSERT INTO utilisateur (nom_utilisateur, email, mot_de_passe, role) VALUES
('admin', 'admin@gmail.com', 'admin123', 'admin'),
('user1', 'user1@gmail.com', 'password1', 'user'),
('user2', 'user2@gmail.com', 'password2', 'user');

INSERT INTO etat (libelle) VALUES
('Fonctionnelle'),
('Panne');

INSERT INTO type_panne (libelle) VALUES
('Carte mere'),
('Alimentation'),
('Disque Dure');

INSERT INTO marque (libelle) VALUES
('DELL'),
('HP'),
('LENOVO'),
('ACER');

INSERT INTO modele (libelle, id_marque) VALUES
('Optiplex', 1), 
('Prodesk', 2),           
('ThinkCenter', 3),       
('ProBook', 2),
('Latitude', 1),
('ThinkCenter', 3),
('Precision',1),
('Veriton',4);


INSERT INTO ordinateur (id_modele, ram, processeur, stockage) VALUES
(1, 16, 'Intel Core i7', 512),
(2, 8, 'Intel Core i7', 256),
(3, 8, 'Intel Core i5', 512),
(4, 16, 'Intel Core i9', 512);
(5, 16, 'Intel Core i5', 512);
(6, 16, 'Intel Core i7', 256);
(7, 8, 'Intel Core i9', 256);
(8, 8, 'Intel Core i7', 256);

INSERT INTO ordinateur_etat (id_ordinateur, id_etat, id_panne, observations) VALUES
(1, 1, NULL, 'Operationnel'),
(1, 1, NULL, 'Opérationnel'),
(1, 2, 3, 'Carte mere defectueuse'),
(2, 1, NULL, 'Fonctionnelle'),
(2, 2, 3, 'Fonctionnelle'),
(3, 1, NULL, 'Fonctionnelle'),
(3, 1, NULL, 'Fonctionnelle'),
(3, 1, NULL, 'Fonctionnelle'),
(4, 1, NULL, 'Fonctionnelle'),
(5, 1, NULL, 'Fonctionnelle'),
(5, 2, 1, 'Fonctionnelle'),
(6, 2, 1, 'Fonctionnelle'),
(7, 1, NULL, 'Fonctionnelle'),
(7, 2, 3, 'Fonctionnelle'),
(8, 1, NULL, 'Fonctionnelle');

DROP TABLE ordinateur_etat ;


ALTER TABLE ordinateur_etat
DROP CONSTRAINT ordinateur_etat_id_ordinateur_fkey;




TRUNCATE TABLE ordinateur_etat RESTART  IDENTITY CASCADE;