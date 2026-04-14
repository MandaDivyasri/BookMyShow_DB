INSERT INTO Theatre (name, location)
VALUES ('PVR Nexus', 'Forum Mall');

INSERT INTO Screen (theatre_id, screen_name)
VALUES 
(1, 'Screen 1'),
(1, 'Screen 2');

INSERT INTO Movie (title, language, duration)
VALUES 
('Dasara', 'Telugu', 150),
('Kisi Ka Bhai Kisi Ki Jaan', 'Hindi', 140),
('Avatar: The Way of Water', 'English', 190);

INSERT INTO Show (movie_id, screen_id, show_date)
VALUES 
(1, 1, '2026-04-15'),
(2, 1, '2026-04-15'),
(3, 2, '2026-04-15');

INSERT INTO Show_Timing (show_id, start_time, end_time)
VALUES 
(1, '12:15:00', '15:00:00'),
(2, '10:00:00', '13:00:00'),
(2, '16:00:00', '19:00:00'),
(3, '13:00:00', '16:30:00');