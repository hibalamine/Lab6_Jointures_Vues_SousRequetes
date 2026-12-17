USE universite_lab6;

-- LEFT JOIN : tous les etudiants avec leurs cours
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i
ON e.id = i.etudiant_id
LEFT JOIN COURS c
ON i.cours_id = c.id;

-- Afficher les etudiants sans inscription
SELECT e.nom
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i
ON e.id = i.etudiant_id
WHERE i.etudiant_id IS NULL;

-- RIGHT JOIN : tous les cours avec leurs inscriptions
SELECT c.titre, i.etudiant_id, i.note
FROM INSCRIPTION i
RIGHT JOIN COURS c
ON i.cours_id = c.id;

-- Afficher les cours sans inscription
SELECT c.titre
FROM INSCRIPTION i
RIGHT JOIN COURS c
ON i.cours_id = c.id
WHERE i.cours_id IS NULL;

-- FULL OUTER JOIN simule avec UNION ALL
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i
ON e.id = i.etudiant_id
LEFT JOIN COURS c
ON i.cours_id = c.id

UNION ALL

SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
RIGHT JOIN INSCRIPTION i
ON e.id = i.etudiant_id
RIGHT JOIN COURS c
ON i.cours_id = c.id
WHERE e.id IS NULL;