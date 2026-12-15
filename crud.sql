-- En tant que créateur·rice, j'ajoute un morceau dans ma playlist (INSERT).
INSERT INTO morceaux
(title, artiste, playlist_id, genre, duree, annee_sortie, nmb_ecoutes, date_ajout)
VALUES
("New Dreams", "Adam Blue", 2, "Pop", 210, "2025-04-02", 0, "2026-12-15");

SELECT * FROM morceaux;
-- UPDATE
UPDATE morceaux
SET nmb_ecoutes=nmb_ecoutes+1
WHERE id=32;

-- DELETE
SELECT * FROM playlist WHERE id=1;
DELETE FROM playlist WHERE id =1;
SELECT * FROM playlist;
SELECT * FROM morceaux;