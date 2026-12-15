-- ajouter le playlist
insert into playlist (nom,pseudo,mood,type,date) 
values 
("Chill Vibes","zakaria","study",TRUE,"2026-12-13"), 
("Happy Energy","amine","gym",TRUE,"2026-12-14"), 
("Sad Moments","Sara","chill",TRUE,"2026-11-04"), 
("My Private Mix","Zakaria","road_trip",FALSE,"2026-12-10"), 
("Road Music","Youssef","road_trip",TRUE,"2026-12-12");

SELECT * FROM playlist;
-- ajouter les morceaux
insert into morceaux (title,artiste,playlist_id,genre,duree,annee_sortie,nmb_ecoutes,date_ajout) 
values 
('Night Dreams','Adam Blue', 6, 'Pop', 210, '2024-02-04', 12, '2026-09-05'), 
('Silent Road', 'Lina Moon', 7, 'Jazz', 185, '2023-05-12', 8, '2026-09-12'), 
('Fire Run', 'Karim Stone', 8, 'Rock', 240, '2022-07-20', 15, '2026-09-18'), 
('Deep Focus', 'Sara Wave', 6, 'Lo-fi', 195, '2025-01-15', 6, '2026-09-25'), 
('Golden Sky', 'Yassine Ray', 9, 'Hip-hop', 220, '2024-09-11', 20, '2026-10-02'), 
('Blue Ocean', 'Nora Light', 7, 'Pop', 205, '2023-04-18', 9, '2026-10-05'), 
('Dark City', 'Adam Blue', 8, 'Rock', 230, '2022-11-22', 17, '2026-10-10'), 
('Soft Rain', 'Lina Moon', 6, 'Jazz', 190, '2025-02-14', 4, '2026-10-15'), 
('Street Life', 'Mehdi Storm', 9, 'Hip-hop', 215, '2024-06-08', 13, '2026-10-20'), 
('Dream Again', 'Sara Wave', 10, 'Lo-fi', 200, '2025-03-01', 7, '2026-10-25'), 
('Last Summer', 'Omar Sky', 6, 'Pop', 225, '2023-08-15', 11, '2026-11-01'), 
('Wild Heart', 'Karim Stone', 8, 'Rock', 250, '2022-10-10', 19, '2026-11-05'), 
('Moonlight', 'Nora Light', 7, 'Jazz', 180,'2024-02-20', 5, '2026-11-10'), 
('No Limits', 'Yassine Ray', 9,'Hip-hop', 235, '2025-04-12', 16, '2026-11-15'), 
('Calm Mind','Mehdi Storm', 10, 'Lo-fi', 205, '2025-05-18', 9, '2026-11-20'),
('New World', 'Omar Sky', 6, 'Pop', 215, '2024-07-09', 14, '2026-12-01'), 
('Thunder', 'Adam Blue', 8, 'Rock', 245, '2023-12-05',21, '2026-12-03'), 
('Sweet Melody', 'Lina Moon', 7, 'Jazz', 195, '2024-04-22', 7, '2026-12-05'), 
('Future', 'Sara Wave', 9, 'Hip-hop', 225, '2025-06-17', 18, '2026-12-08'), 
('Ocean Sleep', 'Nora Light',10, 'Lo-fi', 190, '2025-07-25', 5, '2026-12-10');