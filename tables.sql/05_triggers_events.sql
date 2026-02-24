USE supcount;

#TRIGGER 1 : Vérifie que le payeur est membre du groupe
DROP TRIGGER IF EXISTS verif_membre_avant_depense;
CREATE TRIGGER verif_membre_avant_depense
BEFORE INSERT ON depense
FOR EACH ROW
BEGIN
    IF NOT EXISTS (
        SELECT 1 FROM membre_groupe 
        WHERE id_utilisateur = NEW.paye_par
        AND id_groupe = NEW.id_groupe
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Utilisateur non membre du groupe : dépense interdite';
    END IF;
END;

#TRIGGER 2 : Supprimer justificatifs d’une dépense supprimée
DROP TRIGGER IF EXISTS delete_justificatif_apres_depense;
CREATE TRIGGER delete_justificatif_apres_depense
AFTER DELETE ON depense
FOR EACH ROW
BEGIN
    DELETE FROM justificatif
    WHERE id_depense = OLD.id_depense;
END;

#EVENT 1 : Nettoyage des justificatifs de plus d’un an
DROP EVENT IF EXISTS nettoyage_anciens_justificatifs;
CREATE EVENT nettoyage_anciens_justificatifs
ON SCHEDULE EVERY 1 MONTH
DO
    DELETE FROM justificatif
    WHERE date_upload < DATE_SUB(NOW(), INTERVAL 1 YEAR);

#EVENT 2 : Log quotidien des statistiques
CREATE TABLE IF NOT EXISTS log_stats (
    id_log INT AUTO_INCREMENT PRIMARY KEY,
    date_log DATETIME,
    nb_depenses INT
);

DROP EVENT IF EXISTS log_stats_journalieres;
CREATE EVENT log_stats_journalieres
ON SCHEDULE EVERY 1 DAY
DO
    INSERT INTO log_stats(date_log, nb_depenses)
    SELECT NOW(), COUNT(*) FROM depense;

SET GLOBAL event_scheduler = ON;

#Vue des triggers
SHOW TRIGGERS;
#Vue des événements
SHOW EVENTS;
#Vérification du statut de l'Event Scheduler
SHOW VARIABLES LIKE 'event_scheduler';


