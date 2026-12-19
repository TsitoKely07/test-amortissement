CREATE DATABASE amortissement;


CREATE TABLE amortissement(
    id AUTO_INCREMENT PRIMARY KEY,
    valeur_residuelle DECIMAL(10,2) NOT NULL,
    annee INT NOT NULL,
    amortissement DECIMAL(10,2) NOT NULL,
    amortissement_cumule DECIMAL(10,2) NOT NULL
);

CREATE TABLE immobilisation(
    id AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(255) NOT NULL,
    valeur_initiale DECIMAL(10,2) NOT NULL,
    duree_vie INT NOT NULL
);