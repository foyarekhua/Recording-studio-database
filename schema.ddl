-- Task 2:
-- could not: the albums having at least 2 tracks as well as the recording engineering group having at most 3 members.
-- did not: N/A. I enforced all constraints
-- extra constraints: I made sure that everyone who played in a session was registered as a musician, in occupation. 
-- I did similar constraints for manager and recording engineers.
-- I made sure each studio had a different address
-- Assumptions include:
-- people can share an email address and a phone number (for example, everyone in a band could have access to one email)
-- I also assumed, they would not have multiple email addresses or multiple phone numbers
-- I assumed 2 different bands could have the same name
-- no 2 studios can have the same address
-- I assume if one person leaves a band, the band still exists
-- there are no restrictions on the formatting of addresses and phone numbers so I assume that that is put in correctly

DROP SCHEMA IF EXISTS recording cascade;
CREATE SCHEMA recording;
SET search_path TO recording;

-- function to check the number of engineers in an engineer group for a session.
CREATE OR REPLACE FUNCTION check_num_in_engineergroup()
RETURNS TRIGGER AS $$
BEGIN
    IF (SELECT COUNT(*) FROM EngineerGroup e WHERE e.engineergroup_id = NEW.engineergroup_id) > 3 THEN
        RAISE EXCEPTION 'An engineer group cannot have more than 3 people in it';
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- function to check if the person is a musician
CREATE OR REPLACE FUNCTION is_musician(person_id bigint)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (SELECT 1 FROM Occupation o WHERE o.person_id = $1 AND o.occupation_type = 'musician');
END;
$$ LANGUAGE plpgsql;

-- function to check if the person is a manager
CREATE OR REPLACE FUNCTION is_manager(person_id bigint)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (SELECT 1 FROM Occupation o WHERE o.person_id = $1 AND o.occupation_type = 'manager');
END;
$$ LANGUAGE plpgsql;

-- function to check if the person is an engineer
CREATE OR REPLACE FUNCTION is_engineer(person_id bigint)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (SELECT 1 FROM Occupation o WHERE o.person_id = $1 AND o.occupation_type = 'engineer');
END;
$$ LANGUAGE plpgsql;

-- function to check if the engineer group from Session is in the engineer table
CREATE OR REPLACE FUNCTION is_valid_engineergroup(engineergroup_id bigint)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (SELECT 1 FROM EngineerGroup e WHERE e.engineergroup_id = $1);
END;
$$ LANGUAGE plpgsql;

-- function to check if performers_id from Session is in the Performance table
CREATE OR REPLACE FUNCTION is_valid_performers(performers_id bigint)
RETURNS BOOLEAN AS $$
BEGIN
    RETURN EXISTS (SELECT 1 FROM Performance p WHERE p.performers_id = $1);
END;
$$ LANGUAGE plpgsql;

-- function to sync num_tracks in album to the number of tracks shown in that album in Track
CREATE OR REPLACE FUNCTION update_num_tracks_count()
RETURNS TRIGGER AS $$
DECLARE
    track_count integer;
BEGIN
    IF TG_OP = 'INSERT' THEN
        SELECT COUNT(*) INTO track_count FROM Track WHERE album_id = NEW.album_id;
        IF track_count < 2 THEN
            RAISE EXCEPTION 'An album must have at least 2 tracks';
        END IF;

        UPDATE Album SET num_tracks = track_count WHERE album_id = NEW.album_id;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

-- The possible values for the type of jobs people can have in the database.
CREATE TYPE occupation_type AS ENUM ('musician', 'manager', 'engineer');

CREATE DOMAIN positiveFloat AS real
    DEFAULT NULL
    CHECK (VALUE > 0.0);

-- The sequence to be used to generate id's for people in the database
CREATE SEQUENCE person_id_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;


-- Table of the people in the database
CREATE TABLE People (
    person_id bigint PRIMARY KEY DEFAULT nextval('person_id_seq'),
    full_name varchar(50) NOT NULL,
    email varchar(100) NOT NULL,
    phone_number varchar(15) NOT NULL
);

-- The sequence to be used to generate id's for the occupation table
CREATE SEQUENCE occupation_tb_pk_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of the people and their occupation in the database
CREATE TABLE Occupation (
    occupation_tb_pk bigint PRIMARY KEY DEFAULT nextval('occupation_tb_pk_seq'),
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    occupation_type occupation_type NOT NULL,
    UNIQUE (person_id, occupation_type)
);


-- Table of the Engineers and their certificate in the database
CREATE TABLE Certification (
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    certificate varchar(100) NOT NULL,
    PRIMARY KEY (person_id, certificate)
);

-- The sequence to be used to generate id's for studios in the database
CREATE SEQUENCE studio_id_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of studios, the manager is the current manager
CREATE TABLE Studio (
    studio_id bigint PRIMARY KEY DEFAULT nextval('studio_id_seq'),
    name varchar(50) NOT NULL,
    address varchar(50) NOT NULL,
    manager bigint NOT NULL,
    CONSTRAINT check_is_manager CHECK (is_manager(manager)),
    UNIQUE (address)
);

-- The sequence to be used to generate id's for the Management table
CREATE SEQUENCE management_tb_pk_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of management history
CREATE TABLE Management (
    management_tb_pk_seq bigint PRIMARY KEY DEFAULT nextval('management_tb_pk_seq'),
    studio_id bigint NOT NULL REFERENCES Studio ON DELETE CASCADE,
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    start_date date NOT NULL,
    UNIQUE (studio_id, person_id, start_date),
    CONSTRAINT check_is_manager CHECK (is_manager(person_id))
);

-- Table of Albums and their metadata
CREATE TABLE Album(
    album_id bigint PRIMARY KEY,
    name varchar(100) NOT NULL,
    release_date date NOT NULL,
    num_tracks integer NOT NULL,
    CONSTRAINT num_tracks_constraint CHECK (num_tracks >= 2)
);

-- Table of Tracks and their metadata
CREATE TABLE Track(
    track_id bigint PRIMARY KEY,
    name varchar(100) NOT NULL,
    album_id bigint NOT NULL REFERENCES Album ON DELETE CASCADE
);

-- trigger to make sure an album has at least 2 tracks
CREATE TRIGGER num_tracks_trigger
AFTER INSERT OR UPDATE ON Track
FOR EACH ROW EXECUTE FUNCTION update_num_tracks_count();

-- Table of Recording engineer groups for session
CREATE TABLE EngineerGroup (
    engineergroup_id bigint NOT NULL,
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    PRIMARY KEY (engineergroup_id, person_id),
    CONSTRAINT check_is_engineer CHECK (is_engineer(person_id))
);

-- trigger to check an engineer group has at most 3 people (engineers)
CREATE TRIGGER check_num_in_engineergroup_trigger
BEFORE INSERT OR UPDATE ON EngineerGroup
FOR EACH ROW EXECUTE FUNCTION check_num_in_engineergroup();

-- Table of performances for sessions
CREATE TABLE Performance (
    performers_id bigint NOT NULL,
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    PRIMARY KEY (performers_id, person_id),
    CONSTRAINT check_is_musician CHECK (is_musician(person_id))
);

-- The sequence to be used to generate id's for sessions
CREATE SEQUENCE session_id_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of session
CREATE TABLE Session(
    session_id bigint PRIMARY KEY DEFAULT nextval('session_id_seq'),
    studio_id bigint NOT NULL REFERENCES Studio ON DELETE CASCADE,
    start_datetime timestamp NOT NULL,
    end_datetime timestamp NOT NULL,
    fee positiveFloat NOT NULL,
    engineergroup_id bigint NOT NULL,
    CONSTRAINT check_valid_eng_group CHECK (is_valid_engineergroup(engineergroup_id)),
    performers_id bigint NOT NULL 
    CONSTRAINT check_valid_performers CHECK (is_valid_performers(performers_id)),
    UNIQUE (studio_id, start_datetime)
);

-- The sequence to be used to generate id's for bands
CREATE SEQUENCE segment_id
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of Recording segments
CREATE TABLE RecordingSegment(
    segment_id bigint PRIMARY KEY DEFAULT nextval('segment_id'),
    session_id bigint NOT NULL REFERENCES Session ON DELETE CASCADE,
    length bigint NOT NULL,
    format varchar(10) NOT NULL
);

-- Table of segments in each track
CREATE TABLE SongComposition (
    track_id bigint NOT NULL REFERENCES Track ON DELETE CASCADE,
    segment_id bigint NOT NULL REFERENCES RecordingSegment ON DELETE CASCADE,
    PRIMARY KEY (track_id, segment_id)
);

-- The sequence to be used to generate id's for bands
CREATE SEQUENCE band_id_seq
    AS bigint
    INCREMENT BY 1
    MINVALUE 1;

-- Table of bands.
CREATE TABLE Band (
    band_id bigint PRIMARY KEY DEFAULT nextval('band_id_seq'),
    name varchar(50) NOT NULL
);


-- Table of bands and the musicians in them. Role describes their part in the band (guitarist, vocalist, etc.)
CREATE TABLE BandMembership (
    band_id bigint NOT NULL REFERENCES Band ON DELETE CASCADE,
    person_id bigint NOT NULL REFERENCES People ON DELETE CASCADE,
    role varchar(100) NOT NULL,
    PRIMARY KEY (band_id, person_id),
    CONSTRAINT check_is_musician CHECK (is_musician(person_id))
);
