-- TP SQL: Base de données pour la gestion du tournoi national des Olympiade de Mathématique

-- 1. Création des tables avec les contraintes d'intégrité

-- Table Tournoi
CREATE TABLE Tournoi (
    idTournoi INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    annee INT NOT NULL,
    CONSTRAINT uk_tournoi_annee UNIQUE (annee) -- Garantit qu'il n'y a qu'un seul tournoi par année
);

-- Table Wilaya
CREATE TABLE Wilaya (
    idWilaya INT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL
);

-- Table Lycée
CREATE TABLE Lycee (
    idLycee INT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    idWilaya INT NOT NULL,
    FOREIGN KEY (idWilaya) REFERENCES Wilaya(idWilaya)
);

-- Table Elève
CREATE TABLE Eleve (
    idEleve INT PRIMARY KEY,
    nom VARCHAR(50) NOT NULL,
    prenom VARCHAR(50) NOT NULL,
    date_naiss DATE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    niveau ENUM('1AS', '2AS', '3AS') NOT NULL,
    specialite ENUM('Science', 'Math', 'MathTechnique') NOT NULL,
    idLycee INT NOT NULL,
    FOREIGN KEY (idLycee) REFERENCES Lycee(idLycee)
);

-- Table Epreuve
CREATE TABLE Epreuve (
    idEpreuve INT PRIMARY KEY,
    type ENUM('Algèbre', 'Géométrie', 'Combinatoire') NOT NULL,
    date_epreuve DATE NOT NULL,
    id_tournoi INT NOT NULL,
    FOREIGN KEY (id_tournoi) REFERENCES Tournoi(idTournoi)
);

-- Table Score
CREATE TABLE Score (
    idEleve INT,
    idEpreuve INT,
    points INT NOT NULL CHECK (points >= 0 AND points <= 100),
    PRIMARY KEY (idEleve, idEpreuve),
    FOREIGN KEY (idEleve) REFERENCES Eleve(idEleve),
    FOREIGN KEY (idEpreuve) REFERENCES Epreuve(idEpreuve)
);

-- 2. Insertion des données

-- Insertion dans la table Tournoi
INSERT INTO Tournoi (idTournoi, nom, annee) VALUES 
(1, 'Olympiade Nationale de Mathématiques', 2024),
(2, 'Olympiade Nationale de Mathématiques', 2023),
(3, 'Olympiade Nationale de Mathématiques', 2022),
(4, 'Olympiade Nationale de Mathématiques', 2021);

-- Insertion dans la table Wilaya
INSERT INTO Wilaya (idWilaya, nom) VALUES
(1, 'Alger'),
(2, 'Oran'),
(3, 'Constantine'),
(4, 'Blida'),
(5, 'Tizi Ouzou'),
(6, 'Sétif'),
(7, 'Annaba'),
(8, 'Batna'),
(9, 'Bejaia'),
(10, 'Tlemcen');

-- Insertion dans la table Lycée
INSERT INTO Lycee (idLycee, nom, idWilaya) VALUES
(1, 'Lycée Emir Abdelkader', 1),
(2, 'Lycée Pasteur', 1),
(3, 'Lycée Ibn Badis', 2),
(4, 'Lycée El-Khansa', 3),
(5, 'Lycée Frantz Fanon', 4),
(6, 'Lycée Mouloud Mammeri', 5),
(7, 'Lycée Mohamed Kerouani', 6),
(8, 'Lycée Saint Augustin', 7),
(9, 'Lycée Ben Boulaid', 8),
(10, 'Lycée Abane Ramdane', 9),
(11, 'Lycée Ibn Rochd', 10);

-- Insertion dans la table Elève
INSERT INTO Eleve (idEleve, nom, prenom, date_naiss, email, niveau, specialite, idLycee) VALUES
(1, 'Bensalem', 'Rania', '2008-05-14', 'rania.bensalem@gmail.com', '1AS', 'Math', 1),
(2, 'Mokhtar', 'Ilyes', '2007-03-22', 'ilyes.mokhtar@yahoo.fr', '2AS', 'MathTechnique', 2),
(3, 'Ziani', 'Amina', '2006-07-10', 'amina.ziani@yahoo.fr', '3AS', 'Science', 3),
(4, 'Kacem', 'Yassine', '2008-09-18', 'yassine.kacem@gmail.com', '1AS', 'MathTechnique', 4),
(5, 'Saadi', 'Nour', '2007-11-30', 'nour.saadi@hotmail.com', '2AS', 'Math', 5),
(6, 'Chibane', 'Anis', '2006-02-25', 'anis.chibane@yahoo.fr', '3AS', 'MathTechnique', 6),
(7, 'Hamidi', 'Sara', '2008-06-08', 'sara.hamidi@hotmail.com', '1AS', 'Math', 7),
(8, 'Mehdi', 'Omar', '2007-12-01', 'omar.mehdi@gmail.com', '2AS', 'Science', 8),
(9, 'Belaid', 'Fatima', '2006-04-21', 'fatima.belaid@yahoo.fr', '3AS', 'MathTechnique', 9),
(10, 'Guedda', 'Reda', '2008-08-19', 'reda.guedda@gmail.com', '1AS', 'Science', 10),
(11, 'Zerrouki', 'Salim', '2007-10-05', 'salim.zerrouki@hotmail.com', '2AS', 'Math', 11);

-- Insertion dans la table Epreuve
INSERT INTO Epreuve (idEpreuve, type, date_epreuve, id_tournoi) VALUES
-- Tournoi 2024
(1, 'Algèbre', '2024-05-11', 1),
(2, 'Géométrie', '2024-05-11', 1),
(3, 'Combinatoire', '2024-05-11', 1),
-- Tournoi 2023
(4, 'Algèbre', '2023-05-05', 2),
(5, 'Géométrie', '2023-05-05', 2),
(6, 'Combinatoire', '2023-05-05', 2),
-- Tournoi 2022
(7, 'Algèbre', '2022-06-01', 3),
(8, 'Géométrie', '2022-06-01', 3),
(9, 'Combinatoire', '2022-06-01', 3);

-- Insertion dans la table Score
INSERT INTO Score (idEleve, idEpreuve, points) VALUES
-- Tournoi 2024
(1, 1, 85), (1, 2, 78), (1, 3, 90),
(2, 1, 92), (2, 2, 88), (2, 3, 81),
(3, 1, 75), (3, 2, 89), (3, 3, 95),
(4, 1, 70), (4, 2, 85), (4, 3, 88),
(5, 1, 90), (5, 2, 79), (5, 3, 86),
(6, 1, 82), (6, 2, 91), (6, 3, 87),
(7, 1, 80), (7, 2, 92), (7, 3, 85),
-- Tournoi 2023
(8, 4, 88), (8, 5, 83), (8, 6, 89),
(9, 4, 79), (9, 5, 91), (9, 6, 94),
-- Tournoi 2022
(10, 7, 95), (10, 8, 78), (10, 9, 92),
(11, 7, 84), (11, 8, 88), (11, 9, 90);

-- 3. Interrogation de la base de données

-- 1. Liste des participants à l'édition 2024 du tournoi avec nom, prénom, Lycée et Wilaya
SELECT DISTINCT e.nom, e.prenom, l.nom AS lycee, w.nom AS wilaya
FROM Eleve e
JOIN Lycee l ON e.idLycee = l.idLycee
JOIN Wilaya w ON l.idWilaya = w.idWilaya
JOIN Score s ON e.idEleve = s.idEleve
JOIN Epreuve ep ON s.idEpreuve = ep.idEpreuve
JOIN Tournoi t ON ep.id_tournoi = t.idTournoi
WHERE t.annee = 2024
ORDER BY e.nom, e.prenom;

-- 2. Liste des participants à l'édition 2024 classés selon leur moyenne
SELECT e.nom, e.prenom, l.nom AS lycee, w.nom AS wilaya, AVG(s.points) AS moyenne
FROM Eleve e
JOIN Lycee l ON e.idLycee = l.idLycee
JOIN Wilaya w ON l.idWilaya = w.idWilaya
JOIN Score s ON e.idEleve = s.idEleve
JOIN Epreuve ep ON s.idEpreuve = ep.idEpreuve
JOIN Tournoi t ON ep.id_tournoi = t.idTournoi
WHERE t.annee = 2024
GROUP BY e.idEleve, e.nom, e.prenom, l.nom, w.nom
ORDER BY moyenne DESC;

-- 3. Lauréat de l'édition 2024 avec son lycée et sa wilaya
SELECT e.nom, e.prenom, l.nom AS lycee, w.nom AS wilaya, AVG(s.points) AS moyenne
FROM Eleve e
JOIN Lycee l ON e.idLycee = l.idLycee
JOIN Wilaya w ON l.idWilaya = w.idWilaya
JOIN Score s ON e.idEleve = s.idEleve
JOIN Epreuve ep ON s.idEpreuve = ep.idEpreuve
JOIN Tournoi t ON ep.id_tournoi = t.idTournoi
WHERE t.annee = 2024
GROUP BY e.idEleve, e.nom, e.prenom, l.nom, w.nom
ORDER BY moyenne DESC
LIMIT 1;

-- 4. Les 3 meilleurs Lycées selon la moyenne de leur meilleur participant
SELECT l.nom AS lycee, w.nom AS wilaya, MAX(moyenne_eleve) AS meilleure_moyenne
FROM (
    SELECT e.idLycee, AVG(s.points) AS moyenne_eleve
    FROM Eleve e
    JOIN Score s ON e.idEleve = s.idEleve
    JOIN Epreuve ep ON s.idEpreuve = ep.idEpreuve
    GROUP BY e.idEleve, e.idLycee
) AS moyennes_eleves
JOIN Lycee l ON moyennes_eleves.idLycee = l.idLycee
JOIN Wilaya w ON l.idWilaya = w.idWilaya
GROUP BY l.idLycee, l.nom, w.nom
ORDER BY meilleure_moyenne DESC
LIMIT 3;

-- 5. Élèves ayant une moyenne de score > 80
SELECT e.nom, e.prenom, l.nom AS lycee, w.nom AS wilaya, AVG(s.points) AS moyenne
FROM Eleve e
JOIN Lycee l ON e.idLycee = l.idLycee
JOIN Wilaya w ON l.idWilaya = w.idWilaya
JOIN Score s ON e.idEleve = s.idEleve
GROUP BY e.idEleve, e.nom, e.prenom, l.nom, w.nom
HAVING AVG(s.points) > 80
ORDER BY moyenne DESC;

-- 6. Wilaya avec le plus grand nombre de participants
SELECT w.nom AS wilaya, COUNT(DISTINCT e.idEleve) AS nombre_participants
FROM Wilaya w
JOIN Lycee l ON w.idWilaya = l.idWilaya
JOIN Eleve e ON l.idLycee = e.idLycee
JOIN Score s ON e.idEleve = s.idEleve
GROUP BY w.idWilaya, w.nom
ORDER BY nombre_participants DESC
LIMIT 1;

-- 7. Moyennes de score par wilaya dans l'ordre décroissant
SELECT w.nom AS wilaya, AVG(s.points) AS moyenne_score
FROM Wilaya w
JOIN Lycee l ON w.idWilaya = l.idWilaya
JOIN Eleve e ON l.idLycee = e.idLycee
JOIN Score s ON e.idEleve = s.idEleve
GROUP BY w.idWilaya, w.nom
ORDER BY moyenne_score DESC;

-- 8. Moyennes de score par niveau et spécialité
SELECT e.niveau, e.specialite, AVG(s.points) AS moyenne_score
FROM Eleve e
JOIN Score s ON e.idEleve = s.idEleve
GROUP BY e.niveau, e.specialite
ORDER BY e.niveau, e.specialite;

-- 9. Supprimer les tournois n'ayant aucun participant
DELETE FROM Tournoi
WHERE idTournoi NOT IN (
    SELECT DISTINCT ep.id_tournoi
    FROM Epreuve ep
    JOIN Score s ON ep.idEpreuve = s.idEpreuve
);

-- 10. Mettre à jour la date de l'Epreuve du tournoi de 2024 à '20/05/2024'
UPDATE Epreuve
SET date_epreuve = '2024-05-20'
WHERE id_tournoi = (SELECT idTournoi FROM Tournoi WHERE annee = 2024);