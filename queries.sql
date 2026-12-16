-- Niveau 1
-- afficher les touts catalogue
SELECT * FROM morceaux;

-- afficher le titre et l'artiste de chaque morceau.
SELECT title,artiste FROM morceaux;

-- afficher les playlists avec leur mood.
SELECT nom,pseudo,mood FROM playlist;

-- les genres, sans doublon.
SELECT DISTINCT genre FROM morceaux;

--------------------------------------------------------------------------------------------------------------------------------------------
-- Niveau 2
-- afficher les morceaux de Rap.
SELECT * FROM morceaux WHERE genre='Rap';

-- afficher les morceaux d'un artiste Khaled
SELECT * FROM morceaux WHERE artiste='Khaled';

--  afficher les morceaux de plus de 4 minutes.
SELECT * FROM morceaux WHERE duree > 240;

-- afficher les morceaux sortis entre 2020 et 2024.
SELECT * FROM morceaux WHERE annee_sortie>2020 AND annee_sortie <2024;

-- afficher les morceaux des titres qui contiennent « nuit ».
SELECT * FROM morceaux WHERE title LIKE '%nuit%';

--  afficher le Raï, le Gnaoua et le Chaâbi en une seule requête.
SELECT * FROM morceaux WHERE genre='Raï' OR genre='Gnaoua' OR genre='Chaâbi';

-- afficher les playlists privées au mood study.
SELECT * FROM playlist WHERE mood='study' AND type = FALSE;