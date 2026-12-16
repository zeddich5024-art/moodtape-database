-- ajouter le playlist
insert into playlist (nom,pseudo,mood,type,date) 
values 
("Chill Vibes","zakaria","study",TRUE,"2026-12-13"), 
("Happy Energy","amine","gym",TRUE,"2026-12-14"), 
("Sad Moments","Sara","chill",TRUE,"2026-11-04"), 
("My Private Mix","Zakaria","road_trip",FALSE,"2026-12-10"), 
("Road Music","Youssef","road_trip",TRUE,"2026-12-12");

insert into playlist(nom,pseudo,mood,type,date)
VALUES ("Study Focus", "Zakaria", "Study", FALSE, "2026-12-16");
SELECT * FROM playlist;
-- ajouter les morceaux
insert into morceaux (title,artiste,playlist_id,genre,duree,annee_sortie,nmb_ecoutes,date_ajout) 
values 
('Night Dreams','Adam Blue', 1, 'Pop', 210, 2024, 12, '2026-09-05'), 
('Silent Road', 'Lina Moon', 2, 'Jazz', 185, 2023, 8, '2026-09-12'), 
('Fire Run', 'Karim Stone', 3, 'Rock', 240, 2022, 15, '2026-09-18'), 
('Deep Focus', 'Sara Wave', 1, 'Lo-fi', 195, 2025, 6, '2026-09-25'), 
('Golden Sky', 'Yassine Ray', 4, 'Hip-hop', 220, 2024, 20, '2026-10-02'), 
('Blue Ocean', 'Nora Light', 2, 'Pop', 205, 2023, 9, '2026-10-05'), 
('Dark City', 'Adam Blue', 3, 'Rock', 230, 2022, 17, '2026-10-10'), 
('Soft Rain', 'Lina Moon', 1, 'Jazz', 190, 2025, 4, '2026-10-15'), 
('Street Life', 'Mehdi Storm', 4, 'Hip-hop', 215, 2024, 13, '2026-10-20'), 
('Dream Again', 'Sara Wave', 5, 'Lo-fi', 200, 2025, 7, '2026-10-25'), 
('Last Summer', 'Omar Sky', 1, 'Pop', 225, 2023, 11, '2026-11-01'), 
('Wild Heart', 'Karim Stone', 3, 'Rock', 250, 2022, 19, '2026-11-05'), 
('Moonlight', 'Nora Light', 2, 'Jazz', 180,2024, 5, '2026-11-10'), 
('No Limits', 'Yassine Ray', 4,'Hip-hop', 235, 2025, 16, '2026-11-15'), 
('Calm Mind','Mehdi Storm', 5, 'Lo-fi', 205, 2025, 9, '2026-11-20'),
('Nuit', 'Lartiste', 1, 'Rap', 210, 2024, 25, '2026-12-11'),
('Sans Retour', 'ElGrandeToto', 1, 'Rap', 195, 2023, 32, '2026-12-11'),
('Casablanca', 'Don Bigg', 4, 'Rap', 225, 2022, 18, '2026-12-11'),
('Dreams', '7liwa', 1, 'Rap', 205, 2024, 14, '2026-12-11'),
('Ya Rayah', 'Rachid Taha', 2, 'Raï', 240, 1997, 40, '2026-12-12'),
('Aïcha', 'Khaled', 2, 'Raï', 250, 1996, 55, '2026-12-12'),
('Didi', 'Khaled', 2, 'Raï', 230, 1992, 60, '2026-12-12'),
('Abdelkader', 'Khaled', 5, 'Raï', 260, 1999, 35, '2026-12-12'),
('Mimouna', 'Maâlem Mahmoud Guinia', 3, 'Gnaoua', 320, 2010, 12, '2026-12-13'),
('Sidi Moussa', 'Maâlem Hamid El Kasri', 4, 'Gnaoua', 290, 2015, 20, '2026-12-13'),
('Baba Mimoun', 'Maâlem Sam', 2, 'Gnaoua', 310, 2018, 16, '2026-12-13'),
('Lalla Aicha', 'Maâlem Hamid El Kasri', 5, 'Gnaoua', 280, 2016, 22, '2026-12-13'),
('Abdelkader Ya Boualem', 'Hajja Hamdaouia', 3, 'Chaâbi', 215, 2005, 28, '2026-12-14'),
('Jiti Ma Jiti', 'Daoudi', 2, 'Chaâbi', 225, 2012, 19, '2026-12-14'),
('Lalla Fatima', 'Zina Daoudia', 1, 'Chaâbi', 235, 2019, 31, '2026-12-14')
;
SELECT * FROM morceaux;
