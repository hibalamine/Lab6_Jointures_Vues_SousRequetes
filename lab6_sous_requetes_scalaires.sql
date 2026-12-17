USE universite_lab6;

-- Calculer la moyenne generale des notes
SELECT ROUND(AVG(note), 2) AS moyenne_generale
FROM INSCRIPTION;

-- Afficher les etudiants ayant une note
-- superieure a la moyenne generale
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
WHERE i.note > (
    SELECT AVG(note)
    FROM INSCRIPTION
);

-- Afficher les etudiants dont la moyenne
-- est superieure a la moyenne generale
SELECT e.nom, ROUND(AVG(i.note), 2) AS moyenne
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom
HAVING AVG(i.note) > (
    SELECT AVG(note)
    FROM INSCRIPTION
);

-- Afficher les cours ayant le maximum de credits
SELECT titre, credits
FROM COURS
WHERE credits = (
    SELECT MAX(credits)
    FROM COURS
);