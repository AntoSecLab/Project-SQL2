#BONUS : Mise en place de la réplication MySQL - Serveur Master
#Création d’un utilisateur dédié à la réplication
CREATE USER IF NOT EXISTS 'replicator'@'%' IDENTIFIED BY 'Replicate2024!';

GRANT REPLICATION SLAVE ON *.* TO 'replicator'@'%';
FLUSH PRIVILEGES;

#Verrouillage des tables pour obtenir un point de synchronisation
FLUSH TABLES WITH READ LOCK;

#Récupération de la position courante dans les binlogs
SHOW MASTER STATUS;

#Déverrouillage des tables
UNLOCK TABLES;

USE supcount;

INSERT INTO utilisateur(nom, email, mot_de_passe, date_creation)
VALUES ('test_repli', 'test@replication.com', '123', NOW());

SELECT * FROM utilisateur WHERE nom = 'test_repli';



