USE universite_lab6;

-- Afficher la meilleure note de chaque cours
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
WHERE i.note = (
    SELECT MAX(i2.note)
    FROM INSCRIPTION i2
    WHERE i2.cours_id = c.id
);

-- Afficher les notes superieures a la moyenne de chaque cours
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
WHERE i.note > (
    SELECT AVG(i2.note)
    FROM INSCRIPTION i2
    WHERE i2.cours_id = c.id
);

-- Afficher les etudiants ayant au moins une inscription
SELECT e.nom, e.email
FROM ETUDIANT e
WHERE EXISTS (
    SELECT 1
    FROM INSCRIPTION i
    WHERE i.etudiant_id = e.id
);

-- Afficher les etudiants sans inscription
SELECT e.nom, e.email
FROM ETUDIANT e
WHERE NOT EXISTS (
    SELECT 1
    FROM INSCRIPTION i
    WHERE i.etudiant_id = e.id
);