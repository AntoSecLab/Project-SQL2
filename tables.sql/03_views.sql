#Vue 1 : Affichage des dépenses detaillées
CREATE OR REPLACE VIEW vue_depenses_detaillees AS
SELECT 
    d.id_depense,
    g.nom_groupe,
    u.prenom AS payeur_prenom,
    u.nom AS payeur_nom,
    c.libelle_categorie,
    d.titre,
    d.montant,
    d.date_depense
FROM depense d
JOIN groupe g ON d.id_groupe = g.id_groupe
JOIN utilisateur u ON d.paye_par = u.id_utilisateur
JOIN categorie c ON d.id_categorie = c.id_categorie;

#Vue2 : Calcule le total des dépenses par groupe (Etat des comptes)
CREATE OR REPLACE VIEW vue_total_par_groupe AS
SELECT 
    g.id_groupe,
    g.nom_groupe,
    SUM(d.montant) AS total_depenses
FROM groupe g
LEFT JOIN depense d ON g.id_groupe = d.id_groupe
GROUP BY g.id_groupe, g.nom_groupe;

#Vue3: Affiche combien chaque membre a payé dans chaque groupe
CREATE OR REPLACE VIEW vue_etat_comptes_groupe AS
SELECT 
    g.nom_groupe,
    u.id_utilisateur,
    CONCAT(u.prenom, ' ', u.nom) AS membre,
    SUM(d.montant) AS total_paye
FROM depense d
JOIN groupe g ON d.id_groupe = g.id_groupe
JOIN utilisateur u ON d.paye_par = u.id_utilisateur
GROUP BY g.id_groupe, u.id_utilisateur;

#Vue4: Affiche les remboursements entre utilisateurs
CREATE OR REPLACE VIEW vue_remboursements AS
SELECT 
    t.id_transaction,
    g.nom_groupe,
    CONCAT(u1.prenom, ' ', u1.nom) AS debiteur,
    CONCAT(u2.prenom, ' ', u2.nom) AS destinataire,
    t.montant,
    t.date_transaction
FROM transaction_supcount t
JOIN groupe g ON t.id_groupe = g.id_groupe
JOIN utilisateur u1 ON t.de_utilisateur = u1.id_utilisateur
JOIN utilisateur u2 ON t.vers_utilisateur = u2.id_utilisateur;


