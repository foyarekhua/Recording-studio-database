SET SEARCH_PATH TO recording;


INSERT INTO 
	People(person_id, full_name, email, phone_number) 
VALUES
    (1233, 'Donna Meagle', 'email@email.com', '123-456-7890'),
    (1234, 'Tom Haverford', 'email@email.com', '123-456-7890'),
    (1231, 'April Ludgate', 'email@email.com', '123-456-7890'),
    (1232, 'Leslie Knope', 'email@email.com', '123-456-7890'),
    (5678, 'Ben Wyatt', 'email@email.com', '123-456-7890'),
    (9942, 'Ann Perkins', 'email@email.com', '123-456-7890'),
    (6521, 'Chris Traeger', 'email@email.com', '123-456-7890'),
    (6754, 'Andy Dwyer', 'email@email.com', '123-456-7890'),
    (4523, 'Andrew Burlinson', 'email@email.com', '123-456-7890'),
    (2224, 'Michael Chang', 'email@email.com', '123-456-7890'),
    (7832, 'James Pierson', 'email@email.com', '123-456-7890'),
    (1000, 'Duke Silver', 'email@email.com', '123-456-7890');

INSERT INTO 
	Occupation(person_id, occupation_type) 
VALUES
    (1233, 'manager'),
    (1234, 'manager'),
    (1231, 'manager'),
    (1232, 'manager'),

    (5678, 'engineer'),
    (9942, 'engineer'),
    (6521, 'engineer'),

    (1234, 'musician'),
    (6754, 'musician'),
    (4523, 'musician'),
    (2224, 'musician'),
    (1000, 'musician'),
    (7832, 'musician');

INSERT INTO 
	Studio(studio_id, name, address, manager) 
VALUES
	(1, 'Pawnee Recording Studio', '123 Valley spring lane, Pawnee, Indiana', 1233),
    (2, 'Pawnee Sound', '353 Western Ave, Pawnee, Indiana', 1233),
    (3, 'Eagleton Recording Studio', '829 Division, Eagleton, Indiana', 1232);

INSERT INTO 
	Management(studio_id, person_id, start_date) 
VALUES
    (1, 1233, '2018-12-02'),
    (1, 1234, '2017-01-13'),
    (1, 1231, '2008-03-21'),
    (2, 1233, '2011-05-07'),
    (3, 1232, '2020-09-05'),
    (3, 1234, '2016-09-05'),
    (3, 1232, '2010-09-05');

INSERT INTO 
	Certification(person_id, certificate) 
VALUES
	(5678, 'ABCDEFGH-123I'),
    (5678, 'JKLMNOPQ-456R'),
    (9942, 'SOUND-123-AUDIO');

INSERT INTO 
	Band(band_id, name) 
VALUES
	(1, 'Mouse Rat');

INSERT INTO 
	BandMembership(band_id, person_id, role) 
VALUES
	(1, 6754, 'Vocalist'),
    (1, 4523, 'Guitarist'),
    (1, 2224, 'Vocalist/Bass'),
    (1, 7832, 'Drummer');

INSERT INTO 
	EngineerGroup(engineergroup_id, person_id) 
VALUES
	(1, 5678),
    (1, 9942),
    (2, 5678),
    (3, 6521);

INSERT INTO 
	Performance(performers_id, person_id) 
VALUES
	(1, 6754),
    (1, 4523),
    (1, 2224),
    (1, 1000),
    (1, 7832),

    (2, 6754),
    (2, 4523),
    (2, 2224),
    (2, 7832),

    (3, 6754),
    (3, 1234),

    (4, 6754);

INSERT INTO 
	Session(session_id, studio_id, start_datetime, end_datetime, fee, 
            engineergroup_id, performers_id) 
VALUES
	(1, 1, '2023-01-08 10:00:00', '2023-01-08 15:00:00', 1500.00, 1, 1),
    (2, 1, '2023-01-10 13:00:00', '2023-01-11 14:00:00', 1500.00, 1, 1),
    (3, 1, '2023-01-12 18:00:00', '2023-01-13 20:00:00', 1500.00, 1, 1),
    (4, 1, '2023-03-10 11:00:00', '2023-03-10 23:00:00', 2000.00, 2, 2),
    (5, 1, '2023-03-11 13:00:00', '2023-03-12 15:00:00', 2000.00, 2, 2),
    (6, 2, '2023-03-13 10:00:00', '2023-03-13 20:00:00', 1000.00, 3, 3),
    (7, 3, '2023-09-25 11:00:00', '2023-09-26 23:00:00', 1000.00, 2, 4),
    (8, 3, '2023-09-29 11:00:00', '2023-09-30 23:00:00', 1000.00, 2, 4);


INSERT INTO 
	RecordingSegment(segment_id, session_id, length, format) 
VALUES
	(1, 1, 60, 'WAV'),
    (2, 1, 60, 'WAV'),
    (3, 1, 60, 'WAV'),
    (4, 1, 60, 'WAV'),
    (5, 1, 60, 'WAV'),
    (6, 1, 60, 'WAV'),
    (7, 1, 60, 'WAV'),
    (8, 1, 60, 'WAV'),
    (9, 1, 60, 'WAV'),
    (10, 1, 60, 'WAV'),

    (11, 2, 60, 'WAV'),
    (12, 2, 60, 'WAV'),
    (13, 2, 60, 'WAV'),
    (14, 2, 60, 'WAV'),
    (15, 2, 60, 'WAV'),

    (16, 3, 60, 'WAV'),
    (17, 3, 60, 'WAV'),
    (18, 3, 60, 'WAV'),
    (19, 3, 60, 'WAV'),

    (20, 4, 120, 'WAV'),
    (21, 4, 120, 'WAV'),

    (22, 6, 60, 'WAV'),
    (23, 6, 60, 'WAV'),
    (24, 6, 60, 'WAV'),
    (25, 6, 60, 'WAV'),
    (26, 6, 60, 'WAV'),

    (27, 7, 180, 'AIFF'),
    (28, 7, 180, 'AIFF'),
    (29, 7, 180, 'AIFF'),
    (30, 7, 180, 'AIFF'),
    (31, 7, 180, 'AIFF'),
    (32, 7, 180, 'AIFF'),
    (33, 7, 180, 'AIFF'),
    (34, 7, 180, 'AIFF'),
    (35, 7, 180, 'AIFF'),

    (36, 8, 180, 'WAV'),
    (37, 8, 180, 'WAV'),
    (38, 8, 180, 'WAV'),
    (39, 8, 180, 'WAV'),
    (40, 8, 180, 'WAV'),
    (41, 8, 180, 'WAV');
    

INSERT INTO 
	Album(album_id, name, release_date, num_tracks) 
VALUES
	(1, 'The Awesome Album', '2023-05-25', 2),
    (2, 'Another Awesome Album', '2023-10-29', 5);

INSERT INTO 
	Track(track_id, name, album_id) 
VALUES
	(1, '5,000 Candles in the Wind', 1),
    (2, 'Catch Your Dream', 1),
    (4, 'The Pit', 2),
    (3, 'May Song', 2),
    (5, 'Remember', 2),
    (6, 'The Way You Look Tonight', 2),
    (7, 'Another Song', 2);

INSERT INTO 
	SongComposition(track_id, segment_id) 
VALUES
	(1, 11),
    (1, 12),
    (1, 13),
    (1, 14),
    (1, 15),

    (2, 16),
    (2, 17),
    (2, 18),
    (2, 19),

    (2, 20),
    (2, 21),

    (2, 22),
    (2, 23),
    (2, 24),
    (2, 25),
    (2, 26),

    (1, 22),
    (1, 23),
    (1, 24),
    (1, 25),
    (1, 26),

    (3, 32),
    (3, 33),

    (4, 34),
    (4, 35),

    (5, 36),
    (5, 37),

    (6, 38),
    (6, 39),

    (7, 40),
    (7, 41);