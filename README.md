# moodtape-database

## Présentation du projet

**Moodtape** est une jeune start-up où l'on ne cherche pas un morceau : on choisit un mood (Study, Gym, Chill, Road Trip, Party).

Ce projet consiste à concevoir, créer et remplir une base de données relationnelle pour gérer les playlists et les morceaux de musique.

**Technologies utilisées :**
- MySQL 8
- Docker
- SQL
- Git & GitHub

---

## Commandes Docker

### Création et lancement du conteneur

```bash
docker run --name moodtape-db -e MYSQL_ROOT_PASSWORD=root -d mysql:8.0
```

### Vérifier les conteneurs actifs

```bash
docker ps
```

### Se connecter à MySQL

```bash
docker exec -it moodtape-db mysql -u root -proot
```

### Exécuter un fichier SQL depuis le terminal

```bash
docker exec -i moodtape-db mysql -u root -proot < schema.sql
```

---

## Base de données

### Création de la base de données

```sql
CREATE DATABASE moodtape;
```

### Afficher les bases de données

```sql
SHOW DATABASES;
```

### Sélectionner la base de données

```sql
USE moodtape;
```

---

## Modélisation et création (schema.sql)

La base de données contient deux tables : `playlists` et `morceaux`.

**Relation entre les tables :**
- Une playlist peut contenir plusieurs morceaux.
- Un morceau appartient à une seule playlist.
- Relation : **1:N (One to Many)**.

### Table `playlists`

| Colonne | Type | Contrainte |
|---|---|---|
| id | INT | PRIMARY KEY, AUTO_INCREMENT |
| nom | VARCHAR(100) | NOT NULL |
| createur | VARCHAR(100) | NOT NULL |
| mood | ENUM | NOT NULL |
| vision | ENUM | DEFAULT 'publique' |
| date_creation | DATE | DEFAULT CURRENT_DATE |

### Table `morceaux`

| Colonne | Type | Contrainte |
|---|---|---|
| id | INT | PRIMARY KEY, AUTO_INCREMENT |
| titre | VARCHAR(100) | NOT NULL |
| artiste | VARCHAR(100) | NOT NULL |
| genre | ENUM | NOT NULL |
| duree | INT | NOT NULL, CHECK (duree > 0) |
| annee_sortie | YEAR | NULL |
| nombre_ecoutes | INT | DEFAULT 0, CHECK (nombre_ecoutes >= 0) |
| date_ajout | DATE | DEFAULT CURRENT_DATE |
| playlist_id | INT | NOT NULL, FOREIGN KEY |

**Clé étrangère :**

```sql
CONSTRAINT fk_morceaux_playlist
FOREIGN KEY (playlist_id)
REFERENCES playlists(id)
ON DELETE CASCADE
```

`ON DELETE CASCADE` : lorsqu'une playlist est supprimée, tous ses morceaux sont automatiquement supprimés.

### Vérification des tables

```sql
DESCRIBE playlists;
DESCRIBE morceaux;
```

### Capture d'écran

![DESCRIBE terminal](captures.png)

---

## Insertion des données (seed.sql)

### Insertion dans la table `playlists`

Les playlists sont créées avec différents moods et différents types de visibilité.

```sql
INSERT INTO playlists (nom, createur, mood, vision, date_creation)
VALUES
('Chillax', 'Tony', 'chill', 'publique', '2025-06-24'),
('BEAST', 'Sam', 'gym', 'privée', DEFAULT),
('Fun :D', 'Hamza', 'party', 'privée', '2026-01-07'),
('Adventure', 'Sami', 'road_trip', 'publique', '2024-11-09');
```

### Afficher les playlists

```sql
SELECT * FROM playlists;
```

### Insertion dans la table `morceaux`

Insertion de morceaux avec différents artistes, genres, durées et dates d'ajout.

> Remarque : ajoutez ici les 20 morceaux minimum présents dans votre fichier `seed.sql`.

```sql
INSERT INTO morceaux
(titre, artiste, genre, duree, annee_sortie, nombre_ecoutes, date_ajout, playlist_id)
VALUES
-- Ajouter ici les 20 morceaux du fichier seed.sql
;
```

### Afficher les morceaux

```sql
SELECT * FROM morceaux;
```

---

## Manipulation des données (crud.sql)

### 1. SELECT – Lire les données

```sql
SELECT * FROM morceaux;
```

### 2. INSERT – Ajouter un morceau

```sql
INSERT INTO morceaux
(titre, artiste, genre, duree, annee_sortie, nombre_ecoutes, date_ajout, playlist_id)
VALUES
('lofi rain', 'eevee', 'Lo-fi', 134, 2017, 640100, DEFAULT, 24);
```

### Vérifier l'insertion

```sql
SELECT id, titre, nombre_ecoutes
FROM morceaux
WHERE artiste = 'eevee';
```

### 3. UPDATE – Modifier les données

Augmenter le nombre d'écoutes d'un morceau de 1.

**Vérification avant modification :**

```sql
SELECT * FROM morceaux
WHERE titre = 'lofi rain';
```

```sql
UPDATE morceaux
SET nombre_ecoutes = nombre_ecoutes + 1
WHERE titre = 'lofi rain';
```

### Vérifier la modification

```sql
SELECT id, titre, artiste, nombre_ecoutes
FROM morceaux
WHERE titre = 'lofi rain';
```

### 4. DELETE – Supprimer un morceau

**Vérification avant suppression :**

```sql
SELECT * FROM morceaux
WHERE titre = 'lofi rain';
```

```sql
DELETE FROM morceaux
WHERE titre = 'lofi rain';
```

### Vérifier la suppression

```sql
SELECT * FROM morceaux
WHERE titre = 'lofi rain';
```

---

## 🔎 Requêtes SQL (queries.sql)

### Niveau 1 – Lire

**Afficher tout le catalogue.**

```sql
SELECT * FROM morceaux;
```

**Afficher le titre et l'artiste de chaque morceau.**

```sql
SELECT titre, artiste FROM morceaux;
```

**Afficher les playlists avec leur mood.**

```sql
SELECT nom, mood FROM playlists;
```

**Afficher les genres sans doublons.**

```sql
SELECT DISTINCT genre FROM morceaux;
```

### Niveau 2 – Filtrer

**Afficher les morceaux de Rap.**

```sql
SELECT * FROM morceaux WHERE genre = 'Rap';
```

**Afficher les morceaux d'un artiste précis.**

```sql
SELECT * FROM morceaux WHERE artiste = 'The Weeknd';
```

**Afficher les morceaux de plus de 4 minutes.**

```sql
SELECT * FROM morceaux WHERE duree > 240;
```

**Afficher les morceaux sortis entre 2020 et 2024.**

```sql
SELECT * FROM morceaux
WHERE annee_sortie BETWEEN 2020 AND 2024;
```

**Rechercher les titres contenant « nuit ».**

```sql
SELECT * FROM morceaux WHERE titre LIKE '%nuit%';
```

**Afficher le Raï, le Gnaoua et le Chaâbi.**

```sql
SELECT * FROM morceaux
WHERE genre IN ('Raï', 'Gnaoua', 'Chaâbi');
```

**Afficher les playlists privées au mood Study.**

```sql
SELECT * FROM playlists
WHERE vision = 'privée' AND mood = 'study';
```

### Niveau 3 – Trier et limiter

**Trier les morceaux du plus récent au plus ancien.**

```sql
SELECT * FROM morceaux ORDER BY annee_sortie DESC;
```

**Afficher le Top 5 des morceaux les plus écoutés.**

```sql
SELECT * FROM morceaux
ORDER BY nombre_ecoutes DESC
LIMIT 5;
```

**Afficher les 3 morceaux les plus courts.**

```sql
SELECT * FROM morceaux
ORDER BY duree ASC
LIMIT 3;
```

**Trier par genre puis par titre.**

```sql
SELECT * FROM morceaux
ORDER BY genre ASC, titre ASC;
```

**Afficher les 10 derniers morceaux ajoutés.**

```sql
SELECT * FROM morceaux
ORDER BY date_ajout DESC
LIMIT 10;
```

### Niveau 4 – Calculer

**Nombre total de morceaux.**

```sql
SELECT COUNT(*) AS total_morceaux FROM morceaux;
```

**Durée moyenne en secondes et en minutes.**

```sql
SELECT
    AVG(duree) AS moyenne_secondes,
    ROUND(AVG(duree) / 60, 2) AS moyenne_minutes
FROM morceaux;
```

**Durée du morceau le plus long et du plus court.**

```sql
SELECT
    MAX(duree) AS morceau_plus_long,
    MIN(duree) AS morceau_plus_court
FROM morceaux;
```

**Total des écoutes de la plateforme.**

```sql
SELECT SUM(nombre_ecoutes) AS total_ecoutes
FROM morceaux;
```

**Durée totale du catalogue en minutes.**

```sql
SELECT ROUND(SUM(duree) / 60, 2) AS duree_totale_minutes
FROM morceaux;
```

**Nombre de morceaux dans la playlist numéro 1.**

```sql
SELECT COUNT(*) AS nombre_morceaux
FROM morceaux
WHERE playlist_id = 1;
```

### Niveau 5 – Regrouper

**Nombre de morceaux par genre.**

```sql
SELECT genre, COUNT(*) AS nombre_morceaux
FROM morceaux
GROUP BY genre;
```

**Nombre total d'écoutes par artiste.**

```sql
SELECT artiste, SUM(nombre_ecoutes) AS total_ecoutes
FROM morceaux
GROUP BY artiste
ORDER BY total_ecoutes DESC;
```

**Genres contenant au moins 3 morceaux.**

```sql
SELECT genre, COUNT(*) AS nombre_morceaux
FROM morceaux
GROUP BY genre
HAVING COUNT(*) >= 3;
```

**Nombre de morceaux de chaque playlist.**

```sql
SELECT playlist_id, COUNT(*) AS nombre_morceaux
FROM morceaux
GROUP BY playlist_id;
```

**Playlists contenant au moins 5 morceaux.**

```sql
SELECT playlist_id, COUNT(*) AS nombre_morceaux
FROM morceaux
GROUP BY playlist_id
HAVING COUNT(*) >= 5;
```

---

## Jointures (bonus_jointures.sql)

**Afficher les morceaux avec le nom et le mood de leur playlist.**

```sql
SELECT m.titre, m.artiste, p.nom, p.mood
FROM morceaux AS m
INNER JOIN playlists AS p
    ON m.playlist_id = p.id;
```

**Connaître la durée totale de chaque playlist.**

```sql
SELECT p.nom, SUM(m.duree) AS duree_totale
FROM playlists AS p
INNER JOIN morceaux AS m
    ON p.id = m.playlist_id
GROUP BY p.id, p.nom;
```

**Afficher les playlists vides.**

```sql
SELECT p.*
FROM playlists AS p
LEFT JOIN morceaux AS m
    ON p.id = m.playlist_id
WHERE m.id IS NULL;
```

**Nombre de morceaux par mood.**

```sql
SELECT p.mood, COUNT(m.id) AS nombre_morceaux
FROM playlists AS p
LEFT JOIN morceaux AS m
    ON p.id = m.playlist_id
GROUP BY p.mood;
```
**un second ERD où un morceau peut être dans plusieurs playlists**
[ERD 2](./captures/ERD 2.png)
---

## Structure du projet

```text
moodtape-database/
│
├── captures/
│   └── DESCRIBE terminal.png
│
├── schema.sql
├── seed.sql
├── crud.sql
├── queries.sql
├── bonus_jointures.sql
└── README.md
```

---

## 🚀 Ordre d'exécution des fichiers

Depuis le terminal, exécuter les scripts dans cet ordre :

```bash
docker exec -i moodtape-db mysql -u root -proot < schema.sql

docker exec -i moodtape-db mysql -u root -proot moodtape < seed.sql

docker exec -i moodtape-db mysql -u root -proot moodtape < crud.sql

docker exec -i moodtape-db mysql -u root -proot moodtape < queries.sql

docker exec -i moodtape-db mysql -u root -proot moodtape < bonus_jointures.sql
```

**Remarque :** Le fichier `schema.sql` doit créer et sélectionner la base de données avant de créer les tables.

---

## 👨‍💻 Auteur

**Zakaria Eddich**

Étudiant en Développement Web et Web Mobile – YouCode Safi (UM6P).

- GitHub : https://github.com/zeddich5024-art

