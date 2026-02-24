
#Création de la base de données
CREATE DATABASE supcount
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE supcount;

CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    mot_de_passe VARCHAR(255) NOT NULL,
    prenom VARCHAR(100),
    nom VARCHAR(100),
    date_creation DATETIME NOT NULL
) ENGINE=InnoDB;

CREATE TABLE groupe (
    id_groupe INT AUTO_INCREMENT PRIMARY KEY,
    nom_groupe VARCHAR(255) NOT NULL,
    cree_par INT NOT NULL,
    date_creation DATETIME NOT NULL,
    FOREIGN KEY (cree_par) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE membre_groupe (
    id_groupe INT NOT NULL,
    id_utilisateur INT NOT NULL,
    role VARCHAR(50),
    date_adhesion DATETIME NOT NULL,
    PRIMARY KEY (id_groupe, id_utilisateur),
    FOREIGN KEY (id_groupe) REFERENCES groupe(id_groupe)
        ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE categorie (
    id_categorie INT AUTO_INCREMENT PRIMARY KEY,
    libelle_categorie VARCHAR(255) UNIQUE NOT NULL
) ENGINE=InnoDB;

CREATE TABLE depense (
    id_depense INT AUTO_INCREMENT PRIMARY KEY,
    id_groupe INT NOT NULL,
    paye_par INT NOT NULL,
    id_categorie INT NOT NULL,
    titre VARCHAR(255) NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    date_depense DATETIME NOT NULL,
    FOREIGN KEY (id_groupe) REFERENCES groupe(id_groupe)
        ON DELETE CASCADE,
    FOREIGN KEY (paye_par) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE,
    FOREIGN KEY (id_categorie) REFERENCES categorie(id_categorie)
        ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE part_depense (
    id_depense INT NOT NULL,
    id_utilisateur INT NOT NULL,
    montant_part DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (id_depense, id_utilisateur),
    FOREIGN KEY (id_depense) REFERENCES depense(id_depense)
        ON DELETE CASCADE,
    FOREIGN KEY (id_utilisateur) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE transaction_supcount (
    id_transaction INT AUTO_INCREMENT PRIMARY KEY,
    id_groupe INT NOT NULL,
    de_utilisateur INT NOT NULL,
    vers_utilisateur INT NOT NULL,
    montant DECIMAL(10,2) NOT NULL,
    date_transaction DATETIME NOT NULL,
    FOREIGN KEY (id_groupe) REFERENCES groupe(id_groupe)
        ON DELETE CASCADE,
    FOREIGN KEY (de_utilisateur) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE,
    FOREIGN KEY (vers_utilisateur) REFERENCES utilisateur(id_utilisateur)
        ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE justificatif (
    id_justificatif INT AUTO_INCREMENT PRIMARY KEY,
    id_depense INT NOT NULL,
    chemin_fichier VARCHAR(500) NOT NULL,
    FOREIGN KEY (id_depense) REFERENCES depense(id_depense)
        ON DELETE CASCADE
) ENGINE=InnoDB;
