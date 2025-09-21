SET search_path TO recording;
DROP TABLE IF EXISTS q1 CASCADE;

CREATE TABLE q1 (
	studio_id bigint,
	manager_id bigint,
    manager_name varchar(50),
	num_albums bigint
);


DROP VIEW IF EXISTS final CASCADE;
DROP VIEW IF EXISTS contributions CASCADE;

-- Define views for your intermediate steps here:

-- albums studios have contributed to
CREATE VIEW contributions AS
SELECT DISTINCT studio_id, album_id
FROM SongComposition 
    JOIN Track USING (track_id) 
    JOIN RecordingSegment USING (segment_id)
    JOIN Session USING (session_id);


CREATE VIEW final AS  
SELECT s.studio_id, s.manager AS manager_id, People.full_name AS manager_name, COUNT(c.album_id) AS num_albums
FROM Studio s
LEFT JOIN contributions c ON s.studio_id = c.studio_id
JOIN People ON (s.manager = People.person_id)
GROUP BY s.studio_id, s.manager, People.full_name;


-- Your query that answers the question goes below the "insert into" line:
INSERT INTO q1
SELECT * FROM final;

SELECT * FROM q1;