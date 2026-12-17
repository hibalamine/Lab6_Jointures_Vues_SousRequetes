USE universite_lab6;

-- Etudiants inscrits au cours de bases de donnees
SELECT nom, email
FROM ETUDIANT
WHERE id IN (
    SELECT etudiant_id
    FROM INSCRIPTION
    WHERE cours_id IN (
        SELECT id FROM COURS
        WHERE code = 'BD101'
    )
);

-- Etudiants non inscrits au cours de bases de donnees
SELECT nom, email
FROM ETUDIANT
WHERE id NOT IN (
    SELECT etudiant_id
    FROM INSCRIPTION
    WHERE cours_id IN (
        SELECT id FROM COURS
        WHERE code = 'BD101'
    )
);

-- Professeurs ayant au moins un enseignement
SELECT nom, departement
FROM PROFESSEUR
WHERE id IN (
    SELECT professeur_id
    FROM ENSEIGNEMENT
);

-- Professeurs sans enseignement
SELECT nom, departement
FROM PROFESSEUR
WHERE id NOT IN (
    SELECT professeur_id
    FROM ENSEIGNEMENT
);