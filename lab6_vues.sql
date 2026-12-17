USE universite_lab6;

-- Creation d'une vue contenant le nombre de cours par etudiant
CREATE VIEW vue_etudiant_cours AS
SELECT e.id, e.nom, COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom;

-- Afficher le contenu de la vue
SELECT * FROM vue_etudiant_cours;

-- Afficher les etudiants inscrits a plusieurs cours
SELECT * FROM vue_etudiant_cours
WHERE nombre_cours > 1;

-- Afficher les etudiants sans inscription
SELECT * FROM vue_etudiant_cours
WHERE nombre_cours = 0;

-- Afficher la definition de la vue
SHOW CREATE VIEW vue_etudiant_cours;