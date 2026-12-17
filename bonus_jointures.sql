-- afficher les morceaux avec le nom et le mood de leur playlist.
SELECT morceaux.title,playlist.nom,playlist.mood FROM morceaux INNER JOIN playlist ON morceaux.playlist_id = playlist.id;

-- afficher la durée totale de chaque playlist, avec son nom.
SELECT playlist.nom AS nom_playlist ,SUM(morceaux.duree) AS total_duree FROM morceaux INNER JOIN playlist ON morceaux.playlist_id=playlist.id GROUP BY playlist.nom;

-- afficher les playlists vides.
INSERT INTO playlist(nom,pseudo,mood,type,date)
VALUES ("CHILLAX","TONY","chill",TRUE,"2025-06-24");
SELECT * FROM playlist;
SELECT playlist.nom,COUNT(morceaux.title) FROM playlist LEFT JOIN morceaux ON playlist.id = morceaux.playlist_id GROUP BY playlist.nom HAVING COUNT(morceaux.title)=0;

-- afficher le nombre de morceaux par mood.
SELECT playlist.mood,COUNT(morceaux.playlist_id) FROM playlist INNER JOIN morceaux ON playlist.id = morceaux.playlist_id GROUP BY playlist.mood;