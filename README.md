# Lab 6 - Jointures, vues et sous-requêtes SQL

## Objectif

Ce TP a pour objectif de pratiquer les jointures SQL, les vues, les sous-requêtes et l'optimisation des requêtes sous MySQL.

## Environnement de travail

- MySQL Server 8.0
- MySQL Shell
- Visual Studio Code
- Git et GitHub

## Base de données

La base `universite_lab6` représente un système de gestion universitaire composé de cinq tables :

- ETUDIANT
- PROFESSEUR
- COURS
- ENSEIGNEMENT
- INSCRIPTION

Les données utilisées sont fictives et personnalisées.

## Données utilisées

| Élément | Nombre |
|---|---:|
| Étudiants | 8 |
| Professeurs | 5 |
| Cours | 6 |
| Enseignements | 5 |
| Inscriptions | 22 |

## Contenu du projet

| Fichier | Description |
|---|---|
| lab6_donnees.sql | Création de la base et insertion des données |
| lab6_inner_join.sql | Jointures internes |
| lab6_jointures_externes.sql | LEFT JOIN, RIGHT JOIN et simulation de FULL OUTER JOIN |
| lab6_jointures_multiples.sql | Jointures entre plusieurs tables |
| lab6_vues.sql | Création et utilisation des vues |
| lab6_vues_complexes.sql | Vues complexes et modification des vues |
| lab6_sous_requetes_scalaires.sql | Sous-requêtes scalaires |
| lab6_in_not_in.sql | Utilisation de IN et NOT IN |
| lab6_sous_requetes_correlees.sql | Sous-requêtes corrélées |
| lab6_sous_requetes_select.sql | Sous-requêtes dans SELECT |
| lab6_optimisation.sql | Optimisation avec INDEX et EXPLAIN |

## Notions abordées

- Jointures internes et externes.
- Jointures multiples.
- Création et modification des vues.
- Fonctions d'agrégation.
- Sous-requêtes scalaires et corrélées.
- Utilisation de IN, NOT IN, EXISTS et NOT EXISTS.
- Création des index et analyse des plans d'exécution.

## Remarque

MySQL ne prend pas directement en charge FULL OUTER JOIN. Cette jointure est donc simulée avec LEFT JOIN, RIGHT JOIN et UNION ALL.

Les captures d'écran ne sont pas disponibles en raison d'un problème technique avec l'outil de capture Windows.

## Conclusion

Ce TP m'a permis de pratiquer différentes méthodes d'interrogation d'une base de données relationnelle et de mieux comprendre l'utilisation des jointures, des vues et des sous-requêtes.

## Réalisé par

Heba Lamine

2ème année Génie Informatique

ENS Marrakech