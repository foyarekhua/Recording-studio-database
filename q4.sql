SET search_path TO recording;
DROP TABLE IF EXISTS q4 CASCADE;

CREATE TABLE q4 (
	album_id bigint,
	album_name varchar(50),
    num_sessions int,
    num_players int
);


DROP VIEW IF EXISTS final CASCADE;
DROP VIEW IF EXISTS sessions_in_album CASCADE;
DROP VIEW IF EXISTS performers_in_album CASCADE;
DROP VIEW IF EXISTS album_metadata CASCADE;
DROP VIEW IF EXISTS album_with_most_sessions CASCADE;

-- Define views for your intermediate steps here:

-- sessions in albums
CREATE VIEW sessions_in_album AS
SELECT DISTINCT album_id, session_id
FROM Track
    JOIN SongComposition USING (track_id)
    JOIN RecordingSegment USING (segment_id);

-- performers in albums
CREATE VIEW performers_in_album AS
SELECT DISTINCT album_id, session_id, person_id
FROM sessions_in_album
    JOIN Session USING (session_id)
    JOIN Performance USING (performers_id);

-- A table displaying the number of recording sessions as well as the number of players per album
CREATE VIEW album_metadata AS
SELECT DISTINCT 
    album_id, 
    COUNT(DISTINCT session_id) AS num_sessions, 
    COUNT(DISTINCT person_id) AS num_players
FROM performers_in_album
GROUP BY album_id;

-- The album with the most sessions. Columns are album_id, num_sessions and num_players
CREATE VIEW album_with_most_sessions AS
SELECT *
FROM album_metadata a1
WHERE NOT EXISTS (
	SELECT *
	FROM album_metadata a2
	WHERE a2.num_sessions > a1.num_sessions
);

CREATE VIEW final AS  
SELECT album_id, name AS album_name, num_sessions, num_players
FROM album_with_most_sessions
	JOIN Album USING (album_id);

-- Your query that answers the question goes below the "insert into" line:
INSERT INTO q4
SELECT * FROM final;

SELECT * FROM q4;