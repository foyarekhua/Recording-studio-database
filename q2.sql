SET search_path TO recording;
DROP TABLE IF EXISTS q2 CASCADE;

CREATE TABLE q2 (
	person_id bigint,
	num_sessions int
);


DROP VIEW IF EXISTS final CASCADE;
DROP VIEW IF EXISTS contributions CASCADE;

-- Define views for your intermediate steps here:

-- A mapping of sessions and who have played in them
CREATE VIEW contributions AS
SELECT DISTINCT session_id, person_id
FROM Session JOIN Performance USING (performers_id);


CREATE VIEW final AS  
SELECT p.person_id, COUNT(session_id) AS num_sessions
FROM People p
LEFT JOIN contributions c ON p.person_id = c.person_id
GROUP BY p.person_id;


-- Your query that answers the question goes below the "insert into" line:
INSERT INTO q2
SELECT * FROM final;

SELECT * FROM q2;