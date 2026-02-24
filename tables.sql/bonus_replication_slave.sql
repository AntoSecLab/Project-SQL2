STOP SLAVE;
STOP SLAVE IO_THREAD;
STOP SLAVE SQL_THREAD;
RESET SLAVE ALL;

#BONUS : Mise en place de la réplication MySQL - Serveur Replica
#Configuration de la connexion au serveur master
CHANGE MASTER TO
    MASTER_HOST='192.168.1.70',
    MASTER_USER='replicator',
    MASTER_PASSWORD='Replicate2024!',
    MASTER_LOG_FILE='mysql-bin.000001',
    MASTER_LOG_POS=154;

#Démarrage de la réplication
START SLAVE;

#Vérification de l’état de la réplication
SHOW SLAVE STATUS;

#Vérifie que le Master écoute sur l’IP 192.168.1.70
SHOW VARIABLES LIKE 'bind_address';

SELECT * FROM utilisateur WHERE nom = 'test_repli';

