USE universite_lab6;

-- Afficher les etudiants avec leurs inscriptions
SELECT e.nom, i.cours_id, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i
ON e.id = i.etudiant_id;

-- Afficher les cours et leurs professeurs
SELECT c.titre, p.nom AS professeur, en.annee
FROM COURS c
INNER JOIN ENSEIGNEMENT en
ON c.id = en.cours_id
INNER JOIN PROFESSEUR p
ON en.professeur_id = p.id;

-- Afficher les etudiants avec les titres des cours
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i
ON e.id = i.etudiant_id
INNER JOIN COURS c
ON i.cours_id = c.id;

-- Afficher les etudiants ayant une note superieure a 15
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i
ON e.id = i.etudiant_id
INNER JOIN COURS c
ON i.cours_id = c.id
WHERE i.note > 15
ORDER BY i.note DESC;