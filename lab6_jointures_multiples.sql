USE universite_lab6;

-- Afficher les etudiants, leurs cours et leurs professeurs
SELECT e.nom AS etudiant, c.titre AS cours,
       p.nom AS professeur, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
INNER JOIN ENSEIGNEMENT en ON c.id = en.cours_id
INNER JOIN PROFESSEUR p ON en.professeur_id = p.id;

-- Afficher les cours ayant plus de 4 credits
SELECT e.nom AS etudiant, c.titre AS cours,
       p.nom AS professeur, c.credits
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
INNER JOIN ENSEIGNEMENT en ON c.id = en.cours_id
INNER JOIN PROFESSEUR p ON en.professeur_id = p.id
WHERE c.credits > 4;

-- Afficher les etudiants du departement informatique
-- ayant une note superieure ou egale a 15
SELECT e.nom AS etudiant, c.titre AS cours,
       p.nom AS professeur, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
INNER JOIN ENSEIGNEMENT en ON c.id = en.cours_id
INNER JOIN PROFESSEUR p ON en.professeur_id = p.id
WHERE p.departement = 'Informatique'
AND i.note >= 15
ORDER BY i.note DESC;