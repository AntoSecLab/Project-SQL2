USE supcount;
#INDEX 1 : Optimiser les requêtes sur les dépenses
#Objectif : accélérer les recherches par groupe + tri par date
CREATE INDEX idx_depense_groupe_date
ON depense(id_groupe, date_depense);

#INDEX 2 : Optimiser les recherches dans part_depense
#Objectif : améliorer les calculs de répartition
CREATE INDEX idx_part_depense_composite
ON part_depense(id_depense, id_utilisateur);

#INDEX 3 : Optimiser les transactions financières
#Objectif : accélérer l’affichage des remboursements par groupe
CREATE INDEX idx_transaction_groupe_date
ON transaction_supcount(id_groupe, date_transaction);

#TEST 1 : Vérifier utilisation de l’index sur depense
EXPLAIN SELECT * 
FROM depense
WHERE id_groupe = 1
ORDER BY date_depense DESC;

#TEST 2 : Vérifier l’index de part_depense
EXPLAIN SELECT *
FROM part_depense
WHERE id_depense = 10 AND id_utilisateur = 3;

#TEST 3 : Vérifier l’index de transaction_supcount
EXPLAIN SELECT *
FROM transaction_supcount
WHERE id_groupe = 1
ORDER BY date_transaction DESC;
