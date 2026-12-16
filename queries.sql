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

----------------------------------------------------------------------------------------------------------------------------------------------

-- Niveau 3
-- afficher les morceaux du plus récent au plus ancien.
SELECT * FROM morceaux ORDER BY date_ajout DESC;

-- afficher le Top 5 des morceaux les plus écoutés.
SELECT * FROM morceaux ORDER BY nmb_ecoutes DESC LIMIT 5;

-- afficher les 3 morceaux les plus courts.
SELECT * FROM morceaux ORDER BY duree ASC LIMIT 3;

-- afficher les morceaux triés par genre, puis par titre.
SELECT * FROM morceaux ORDER BY genre ASC , title ASC;

--  afficher les 10 derniers morceaux ajoutés.
SELECT * FROM morceaux ORDER BY date_ajout DESC LIMIT 10;

-------------------------------------------------------------------------------------------------------------------------------

-- Niveau 4
-- afficher le nombre total de morceaux.
SELECT COUNT(*) FROM morceaux;

-- afficher a durée moyenne, en secondes puis en minutes arrondies.
SELECT SUM(duree)/COUNT(*) AS moyenne_en_secondes FROM morceaux;
SELECT SUM(duree)/(COUNT(*) * 60) AS moyenne_en_minutes FROM morceaux;

-- afficher la durée du morceau le plus long et du plus court.
SELECT MIN(duree),MAX(duree) FROM morceaux;

-- afficher le total des écoutes de la plateforme.
SELECT SUM(nmb_ecoutes) FROM morceaux;

-- afficher la durée totale du catalogue en minutes.
SELECT SUM(duree)/60 AS catalogue_en_minutes FROM morceaux;

-- afficher combien de morceaux contient la playlist n°1.
SELECT COUNT(*) FROM morceaux WHERE playlist_id=1;

--------------------------------------------------------------------------------------------------------------------------------------------------

