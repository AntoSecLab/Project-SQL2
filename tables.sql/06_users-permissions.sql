#06 - Création des utilisateurs et rôles
USE supcount;
#Section 1 : Création des utilisateurs SQL
#Utilisateur administrateur (accès complet à la base)
CREATE USER IF NOT EXISTS 'app_admin'@'%' IDENTIFIED BY 'AdminStrongPwd1!';
#Utilisateur applicatif (utilisé par l'application)
CREATE USER IF NOT EXISTS 'app_user'@'%' IDENTIFIED BY 'UserStrongPwd1!';
#Utilisateur en lecture seule (consultation de statistiques)
CREATE USER IF NOT EXISTS 'app_read'@'%' IDENTIFIED BY 'ReadOnlyPwd1!';
#Section 2 : Attribution des permissions
#Administrateur : accès TOTAL à la base SupCount
GRANT ALL PRIVILEGES ON supcount.* TO 'app_admin'@'%';
#Utilisateur applicatif : accès limité (lecture + écriture)
GRANT SELECT, INSERT, UPDATE, DELETE 
ON supcount.* TO 'app_user'@'%';
#Restriction supplémentaire :
#L'utilisateur applicatif NE peut PAS modifier les triggers, events, procédures ou structure
REVOKE ALTER, CREATE ROUTINE, ALTER ROUTINE, TRIGGER 
ON supcount.* FROM 'app_user'@'%';
#Utilisateur lecture seule : uniquement SELECT
GRANT SELECT ON supcount.* TO 'app_read'@'%';
#Section 3 : Rafraîchissement des privilèges
FLUSH PRIVILEGES;
#Section 4 : Vérifications (à exécuter pour contrôler)
SHOW GRANTS FOR 'app_admin'@'%';
SHOW GRANTS FOR 'app_user'@'%';
SHOW GRANTS FOR 'app_read'@'%';

