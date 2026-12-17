USE universite_lab6;

-- Afficher les index existants
SHOW INDEX FROM INSCRIPTION;
SHOW INDEX FROM COURS;

-- Analyser une requete avec des jointures
EXPLAIN
SELECT e.nom, c.titre
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id;

-- Analyser la recherche des notes avant optimisation
EXPLAIN
SELECT cours_id, MAX(note) AS meilleure_note
FROM INSCRIPTION
GROUP BY cours_id;

-- Creation d'un index compose
CREATE INDEX idx_cours_note
ON INSCRIPTION(cours_id, note);

-- Verification du nouvel index
SHOW INDEX FROM INSCRIPTION;

-- Analyser la requete apres creation de l'index
EXPLAIN
SELECT cours_id, MAX(note) AS meilleure_note
FROM INSCRIPTION
GROUP BY cours_id;

-- Comparaison avec une sous-requete correlee
EXPLAIN
SELECT e.nom, c.titre, i.note
FROM ETUDIANT e
INNER JOIN INSCRIPTION i ON e.id = i.etudiant_id
INNER JOIN COURS c ON i.cours_id = c.id
WHERE i.note = (
    SELECT MAX(i2.note)
    FROM INSCRIPTION i2
    WHERE i2.cours_id = c.id
);