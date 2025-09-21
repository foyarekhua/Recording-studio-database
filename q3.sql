SET search_path TO recording;
DROP TABLE IF EXISTS q3 CASCADE;

CREATE TABLE q3 (
	session_id bigint,
	name varchar(50)
);


DROP VIEW IF EXISTS final CASCADE;
DROP VIEW IF EXISTS length_per_session CASCADE;
DROP VIEW IF EXISTS session_with_greatest_total_length CASCADE;

-- Define views for your intermediate steps here:

-- A mapping of sessions and the number of seconds contributed to the session
CREATE VIEW length_per_session AS
SELECT DISTINCT session_id, SUM(length) AS total_length
FROM RecordingSegment
GROUP BY session_id;

-- The session with the greatest total length
CREATE VIEW session_with_greatest_total_length AS
SELECT DISTINCT session_id, total_length
FROM length_per_session l1
WHERE NOT EXISTS (
	SELECT *
	FROM length_per_session l2
	WHERE l2.total_length > l1.total_length
);

CREATE VIEW final AS  
SELECT session_id, full_name AS name
FROM session_with_greatest_total_length
	JOIN Session USING (session_id)
	JOIN Performance USING (performers_id) 
	JOIN People USING (person_id);

-- Your query that answers the question goes below the "insert into" line:
INSERT INTO q3
SELECT * FROM final;

SELECT * FROM q3;