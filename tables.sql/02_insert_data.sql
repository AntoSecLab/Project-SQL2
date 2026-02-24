
USE supcount;

#INSERT UTILISATEURS (25)
INSERT INTO utilisateur (email, mot_de_passe, prenom, nom, date_creation) VALUES
('luffy@mail.com', 'pwd123', 'Monkey D.', 'Luffy', '2023-01-10 12:00:00'),
('zoro@mail.com', 'pwd123', 'Roronoa', 'Zoro', '2023-01-11 13:00:00'),
('sanji@mail.com', 'pwd123', 'Vinsmoke', 'Sanji', '2023-01-12 14:00:00'),
('nami@mail.com', 'pwd123', 'Nami', 'Bellmere', '2023-01-13 15:00:00'),
('robin@mail.com', 'pwd123', 'Nico', 'Robin', '2023-01-14 16:00:00'),

('shanks@mail.com', 'pwd123', 'Figarland', 'Shanks', '2023-02-10 12:00:00'),
('beckman@mail.com', 'pwd123', 'Benn', 'Beckman', '2023-02-11 13:00:00'),
('lucky@mail.com', 'pwd123', 'Lucky', 'Roux', '2023-02-12 14:00:00'),
('yasopp@mail.com', 'pwd123', 'Yasopp', 'Roux', '2023-02-13 15:00:00'),
('rockstar@mail.com', 'pwd123', 'Rockstar', 'Flame', '2023-02-14 16:00:00'),

('law@mail.com', 'pwd123', 'Trafalgar D.', 'Water Law', '2023-03-10 12:00:00'),
('bepo@mail.com', 'pwd123', 'Bepo', 'Polar', '2023-03-11 13:00:00'),
('shachi@mail.com', 'pwd123', 'Shachi', 'Killer', '2023-03-12 14:00:00'),
('penguin@mail.com', 'pwd123', 'Penguin', 'Black', '2023-03-13 15:00:00'),
('jeanbart@mail.com', 'pwd123', 'Jean', 'Bart', '2023-03-14 16:00:00'),

('garp@mail.com', 'pwd123', 'Monkey D.', 'Garp', '2023-04-10 12:00:00'),
('bogard@mail.com', 'pwd123', 'Bogard', 'Silver', '2023-04-11 13:00:00'),
('helmeppo@mail.com', 'pwd123', 'Helmeppo', 'Morgan', '2023-04-12 14:00:00'),
('koby@mail.com', 'pwd123', 'Koby', 'Marine', '2023-04-13 15:00:00'),
('tashigi@mail.com', 'pwd123', 'Tashigi', 'Kuina', '2023-04-14 16:00:00'),

('bigmom@mail.com', 'pwd123', 'Charlotte', 'Linlin', '2023-05-10 12:00:00'),
('katakuri@mail.com', 'pwd123', 'Charlotte', 'Katakuri', '2023-05-11 13:00:00'),
('smoothie@mail.com', 'pwd123', 'Charlotte', 'Smoothie', '2023-05-12 14:00:00'),
('cracker@mail.com', 'pwd123', 'Charlotte', 'Cracker', '2023-05-13 15:00:00'),
('perospero@mail.com', 'pwd123', 'Charlotte', 'Perospero', '2023-05-14 16:00:00');


#INSERT GROUPES (5)
INSERT INTO groupe (nom_groupe, cree_par, date_creation) VALUES
('Equipage de Luffy', 1, '2024-01-01 10:00:00'),
('Equipage de Shanks', 6, '2024-02-01 10:00:00'),
('Equipage de Trafalgar Law', 11, '2024-03-01 10:00:00'),
('Marine de Garp', 16, '2024-04-01 10:00:00'),
('Equipage de Big Mom', 21, '2024-05-01 10:00:00');


#INSERT MEMBRE_GROUPE (25)
#Groupe 1
INSERT INTO membre_groupe VALUES
(1,1,'admin','2024-01-02 10:00:00'),
(1,2,'membre','2024-01-02 10:10:00'),
(1,3,'membre','2024-01-02 10:20:00'),
(1,4,'membre','2024-01-02 10:30:00'),
(1,5,'membre','2024-01-02 10:40:00');

#Groupe 2
INSERT INTO membre_groupe VALUES
(2,6,'admin','2024-02-02 10:00:00'),
(2,7,'membre','2024-02-02 10:10:00'),
(2,8,'membre','2024-02-02 10:20:00'),
(2,9,'membre','2024-02-02 10:30:00'),
(2,10,'membre','2024-02-02 10:40:00');

#Groupe 3
INSERT INTO membre_groupe VALUES
(3,11,'admin','2024-03-02 10:00:00'),
(3,12,'membre','2024-03-02 10:10:00'),
(3,13,'membre','2024-03-02 10:20:00'),
(3,14,'membre','2024-03-02 10:30:00'),
(3,15,'membre','2024-03-02 10:40:00');

#roupe 4
INSERT INTO membre_groupe VALUES
(4,16,'admin','2024-04-02 10:00:00'),
(4,17,'membre','2024-04-02 10:10:00'),
(4,18,'membre','2024-04-02 10:20:00'),
(4,19,'membre','2024-04-02 10:30:00'),
(4,20,'membre','2024-04-02 10:40:00');

#Groupe 5
INSERT INTO membre_groupe VALUES
(5,21,'admin','2024-05-02 10:00:00'),
(5,22,'membre','2024-05-02 10:10:00'),
(5,23,'membre','2024-05-02 10:20:00'),
(5,24,'membre','2024-05-02 10:30:00'),
(5,25,'membre','2024-05-02 10:40:00');

#INSERT CATEGORIES
INSERT INTO categorie (libelle_categorie) VALUES
('Nourriture'),
('Navigation'),
('Réparations'),
('Armement'),
('Logistique'),
('Médecine'),
('Fête');

#INSERT DEPENSES (25)
#Equipage de Luffy
INSERT INTO depense (id_groupe, paye_par, id_categorie, titre, montant, date_depense) VALUES
(1,3,1,'Courses de l\'équipage', 120.50,'2024-01-05 12:00:00'),
(1,4,2,'Cartes de navigation', 80,'2024-01-06 14:00:00'),
(1,5,7,'Livres et archives', 60.75,'2024-01-07 16:00:00'),
(1,2,3,'Affûtage des sabres', 45,'2024-01-08 10:00:00'),
(1,1,1,'Repas spécial', 150,'2024-01-09 18:00:00');

#Equipage de Shanks
INSERT INTO depense (id_groupe, paye_par, id_categorie, titre, montant, date_depense) VALUES
(2,6,7,'Grande fête sur le navire', 200.00,'2024-02-05 20:00:00'),
(2,7,4,'Munitions pour fusils', 95.50,'2024-02-06 11:00:00'),
(2,8,1,'Repas de l\'équipage', 110,'2024-02-07 13:00:00'),
(2,9,5,'Ravitaillement logistique', 70,'2024-02-08 15:00:00'),
(2,10,3,'Réparations du Red Force', 180.90,'2024-02-09 17:00:00');

#Equipage de Trafalgar Law
INSERT INTO depense (id_groupe, paye_par, id_categorie, titre, montant, date_depense) VALUES
(3,11,6,'Matériel médical', 130.25,'2024-03-05 14:00:00'),
(3,12,5,'Ravitaillement du Polar Tang', 75,'2024-03-06 15:00:00'),
(3,13,3,'Maintenance du navire', 90.40,'2024-03-07 10:00:00'),
(3,14,1,'Repas pour l\'équipage', 65,'2024-03-08 18:00:00'),
(3,15,4,'Armes de défense', 120,'2024-03-09 19:00:00');

#Marine de Garp
INSERT INTO depense (id_groupe, paye_par, id_categorie, titre, montant, date_depense) VALUES
(4,16,4,'Renforcement des boulets', 88.90,'2024-04-05 10:00:00'),
(4,17,1,'Rations Marines', 150,'2024-04-06 12:00:00'),
(4,18,5,'Logistique des missions', 60,'2024-04-07 14:00:00'),
(4,19,6,'Traitements médicaux', 95.25,'2024-04-08 16:00:00'),
(4,20,3,'Réparation navire Marineford', 200,'2024-04-09 09:00:00');

#Equipage de Big Mom
INSERT INTO depense (id_groupe, paye_par, id_categorie, titre, montant, date_depense) VALUES
(5,21,1,'Gigantesque banquet sucré', 250,'2024-05-05 11:00:00'),
(5,22,4,'Armement sucré', 130.50,'2024-05-06 14:00:00'),
(5,23,5,'Logistique Totto Land', 80.75,'2024-05-07 13:00:00'),
(5,24,3,'Réparations du Sweet Commander Ship', 175,'2024-05-08 15:00:00'),
(5,25,7,'Grande fête des Homies', 200.35,'2024-05-09 20:00:00');

#PARTS DE DEPENSE : Groupe 1 (Luffy)
INSERT INTO part_depense VALUES
(1,1,24.10),(1,2,24.10),(1,3,24.10),(1,4,24.10),(1,5,24.10),
(2,1,16.00),(2,2,16.00),(2,3,16.00),(2,4,16.00),(2,5,16.00),
(3,1,12.15),(3,2,12.15),(3,3,12.15),(3,4,12.15),(3,5,12.15),
(4,1,9.00),(4,2,9.00),(4,3,9.00),(4,4,9.00),(4,5,9.00),
(5,1,30.00),(5,2,30.00),(5,3,30.00),(5,4,30.00),(5,5,30.00);

#Groupe 2 (Shanks)
INSERT INTO part_depense VALUES
(6,6,40),(6,7,40),(6,8,40),(6,9,40),(6,10,40),
(7,6,19.10),(7,7,19.10),(7,8,19.10),(7,9,19.10),(7,10,19.10),
(8,6,22),(8,7,22),(8,8,22),(8,9,22),(8,10,22),
(9,6,14),(9,7,14),(9,8,14),(9,9,14),(9,10,14),
(10,6,36.18),(10,7,36.18),(10,8,36.18),(10,9,36.18),(10,10,36.18);

#Groupe 3 (Law)
INSERT INTO part_depense VALUES
(11,11,26.05),(11,12,26.05),(11,13,26.05),(11,14,26.05),(11,15,26.05),
(12,11,15),(12,12,15),(12,13,15),(12,14,15),(12,15,15),
(13,11,18.08),(13,12,18.08),(13,13,18.08),(13,14,18.08),(13,15,18.08),
(14,11,13),(14,12,13),(14,13,13),(14,14,13),(14,15,13),
(15,11,24),(15,12,24),(15,13,24),(15,14,24),(15,15,24);

#Groupe 4 (Garp)
INSERT INTO part_depense VALUES
(16,16,17.78),(16,17,17.78),(16,18,17.78),(16,19,17.78),(16,20,17.78),
(17,16,30),(17,17,30),(17,18,30),(17,19,30),(17,20,30),
(18,16,12),(18,17,12),(18,18,12),(18,19,12),(18,20,12),
(19,16,19.05),(19,17,19.05),(19,18,19.05),(19,19,19.05),(19,20,19.05),
(20,16,40),(20,17,40),(20,18,40),(20,19,40),(20,20,40);

#Groupe 5 (Big Mom)
INSERT INTO part_depense VALUES
(21,21,50),(21,22,50),(21,23,50),(21,24,50),(21,25,50),
(22,21,26.10),(22,22,26.10),(22,23,26.10),(22,24,26.10),(22,25,26.10),
(23,21,16.15),(23,22,16.15),(23,23,16.15),(23,24,16.15),(23,25,16.15),
(24,21,35),(24,22,35),(24,23,35),(24,24,35),(24,25,35),
(25,21,40.07),(25,22,40.07),(25,23,40.07),(25,24,40.07),(25,25,40.07);

#Luffy rembourse Sanji pour une dépense
INSERT INTO transaction_supcount (id_groupe, de_utilisateur, vers_utilisateur, montant, date_transaction) VALUES
(1,1,3,25,'2024-01-15 10:00:00'),
(1,2,4,10,'2024-01-16 11:00:00');

#Shanks rembourse Beckman
INSERT INTO transaction_supcount (id_groupe, de_utilisateur, vers_utilisateur, montant, date_transaction) VALUES
(2,6,7,50,'2024-02-15 14:00:00');

#Law rembourse Bepo
INSERT INTO transaction_supcount (id_groupe, de_utilisateur, vers_utilisateur, montant, date_transaction) VALUES
(3,11,12,30,'2024-03-15 15:00:00');

#Garp rembourse Bogard
INSERT INTO transaction_supcount (id_groupe, de_utilisateur, vers_utilisateur, montant, date_transaction) VALUES
(4,16,17,40,'2024-04-15 16:00:00');

#Big Mom rembourse Katakuri
INSERT INTO transaction_supcount (id_groupe, de_utilisateur, vers_utilisateur, montant, date_transaction) VALUES
(5,21,22,60,'2024-05-15 17:00:00');


INSERT INTO justificatif (id_depense, chemin_fichier) VALUES
(1,'/files/depense1_ticket.jpg'),
(6,'/files/depense6_facture.png'),
(11,'/files/depense11_medical.pdf'),
(16,'/files/depense16_armement.jpg'),
(21,'/files/depense21_banquet.png');


