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
-- 