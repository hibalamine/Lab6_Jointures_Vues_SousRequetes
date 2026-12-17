USE universite_lab6;

-- Creation d'une vue des moyennes des etudiants
CREATE VIEW vue_notes_moyennes AS
SELECT e.nom, AVG(i.note) AS moyenne
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom;

-- Afficher les moyennes
SELECT * FROM vue_notes_moyennes;

-- Afficher les etudiants ayant une moyenne de 15 ou plus
SELECT nom, ROUND(moyenne, 2) AS moyenne
FROM vue_notes_moyennes
WHERE moyenne >= 15
ORDER BY moyenne DESC;

-- Modification de la vue pour ajouter les emails
ALTER VIEW vue_etudiant_cours AS
SELECT e.id, e.nom, e.email,
       COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom, e.email;

-- Afficher la vue apres modification
SELECT * FROM vue_etudiant_cours;

-- Afficher les vues de la base
SHOW FULL TABLES WHERE Table_type = 'VIEW';