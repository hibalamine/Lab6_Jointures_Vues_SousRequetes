USE universite_lab6;

-- Nombre de cours par etudiant avec une sous-requete
SELECT e.nom,
    (SELECT COUNT(*)
     FROM INSCRIPTION i
     WHERE i.etudiant_id = e.id) AS nombre_cours
FROM ETUDIANT e;

-- Requete equivalente avec LEFT JOIN
SELECT e.nom, COUNT(i.cours_id) AS nombre_cours
FROM ETUDIANT e
LEFT JOIN INSCRIPTION i ON e.id = i.etudiant_id
GROUP BY e.id, e.nom;

-- Afficher la moyenne de chaque etudiant
SELECT e.nom,
    (SELECT ROUND(AVG(i.note), 2)
     FROM INSCRIPTION i
     WHERE i.etudiant_id = e.id) AS moyenne
FROM ETUDIANT e;

-- Afficher le nombre d'etudiants par cours
SELECT c.titre,
    (SELECT COUNT(*)
     FROM INSCRIPTION i
     WHERE i.cours_id = c.id) AS nombre_etudiants
FROM COURS c;