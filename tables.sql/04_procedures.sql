USE supcount;

DELIMITER $$

#PROCÉDURE 1 : Ajouter une dépense complète
CREATE PROCEDURE ajouter_depense(
    IN p_id_groupe INT,
    IN p_paye_par INT,
    IN p_id_categorie INT,
    IN p_titre VARCHAR(255),
    IN p_montant DECIMAL(10,2),
    IN p_date DATETIME
)
BEGIN
    DECLARE v_id_depense INT;
    DECLARE v_nombre_membres INT;
    DECLARE v_part DECIMAL(10,2);

    #Récupère le nombre de membres du groupe
    SELECT COUNT(*) INTO v_nombre_membres
    FROM membre_groupe
    WHERE id_groupe = p_id_groupe;

    #Calcul automatique de la part
    SET v_part = p_montant / v_nombre_membres;

    #Insère la dépense
    INSERT INTO depense(id_groupe, paye_par, id_categorie, titre, montant, date_depense)
    VALUES (p_id_groupe, p_paye_par, p_id_categorie, p_titre, p_montant, p_date);

    #Récupère l'id de la dépense créée
    SET v_id_depense = LAST_INSERT_ID();

    #Insère les parts pour chaque membre
    INSERT INTO part_depense(id_depense, id_utilisateur, montant_part)
    SELECT v_id_depense, id_utilisateur, v_part
    FROM membre_groupe
    WHERE id_groupe = p_id_groupe;

END$$

DELIMITER ;

DELIMITER $$

#PROCÉDURE 2 : État des comptes d'un groupe
CREATE PROCEDURE obtenir_etat_comptes(IN p_id_groupe INT)
BEGIN
    SELECT 
        u.id_utilisateur,
        CONCAT(u.prenom, ' ', u.nom) AS utilisateur,
        
        #Total payé
        IFNULL((
            SELECT SUM(d.montant)
            FROM depense d
            WHERE d.paye_par = u.id_utilisateur
            AND d.id_groupe = p_id_groupe
        ), 0) AS total_paye,

        #Total dû (somme des parts)
        IFNULL((
            SELECT SUM(p.montant_part)
            FROM part_depense p
            JOIN depense d2 ON d2.id_depense = p.id_depense
            WHERE p.id_utilisateur = u.id_utilisateur
            AND d2.id_groupe = p_id_groupe
        ), 0) AS total_du,

        #Solde final
        ( 
            IFNULL((SELECT SUM(d.montant) 
                    FROM depense d 
                    WHERE d.paye_par = u.id_utilisateur 
                    AND d.id_groupe = p_id_groupe), 0)
          -
            IFNULL((SELECT SUM(p.montant_part) 
                    FROM part_depense p
                    JOIN depense d2 ON d2.id_depense = p.id_depense
                    WHERE p.id_utilisateur = u.id_utilisateur
                    AND d2.id_groupe = p_id_groupe), 0)
        ) AS solde

    FROM membre_groupe mg
    JOIN utilisateur u ON u.id_utilisateur = mg.id_utilisateur
    WHERE mg.id_groupe = p_id_groupe;
END$$

DELIMITER ;
