--Assigment 2


--phase1

DO $$
DECLARE 
v_email members.email%TYPE;
v_booking INT;

BEGIN 
SELECT email INTO v_email 
FROM members
ORDER BY member_id LIMIT 1; 

SELECT COUNT(*)
INTO v_booking 
FROM bookings b JOIN members m
ON b.member_id = m.member_id
WHERE m.email = v_email;

RAISE NOTICE 'EMAIL:%, BOOKING:%',
v_email, v_booking;
END $$;

--short NOTE
/*A plain SQL `SELECT` statement is used to retrieve data directly from the database.
A PL/pgSQL block allows us to use variables, execute multiple statements in sequence.*/

--phase2
--ONE:

DO $$
DECLARE
v_status members.status%TYPE;
BEGIN
SELECT status
INTO v_status
FROM members
WHERE member_id=1;

IF v_status = 'active' THEN 
RAISE NOTICE 'active';
ELSIF v_status = 'inactive' THEN 
RAISE NOTICE 'inactive';
 END IF;
END $$;


--TWO:
DO $$
DECLARE 
v_classes classes.class_name%TYPE;
BEGIN
FOR v_classes IN 
SELECT class_name 
FROM classes 
WHERE category_id= 1
LOOP
RAISE NOTICE 'CLASS_NAME: %' , v_classes;
END LOOP;
END$$;


--THREE
DO $$
DECLARE
    v_trainer_id INT := 1;
    v_counter INT := 0;
    v_total_sessions INT;
BEGIN
    SELECT COUNT(*)
    INTO v_total_sessions
    FROM sessions
    WHERE trainer_id = v_trainer_id;

    WHILE v_counter < v_total_sessions LOOP
        v_counter := v_counter + 1;
    END LOOP;

    RAISE NOTICE 'Trainer % has led % sessions.',
        v_trainer_id, v_counter;
END $$;

--Phase 3: Functions
CREATE OR REPLACE FUNCTION full_name_function (p_member_id INT)
RETURNS TEXT 
LANGUAGE plpgsql 
AS $$
DECLARE 
v_full_name members.first_name%TYPE;
BEGIN
    SELECT first_name || ' ' || last_name
    INTO v_full_name
    FROM members
    WHERE member_id = p_member_id;

    RETURN v_full_name;
END;
$$;

--average
SELECT t.trainer_id, b.rating, t.trainer_id
FROM bookings b
JOIN sessions s
ON b.session_id = s.session_id
JOIN trainers t
ON s.trainer_id = t.trainer_id
WHERE t.trainer_id = 1;

CREATE OR REPLACE FUNCTION avg_rating_by_trainer(p_trainer_id INT)
RETURNS NUMERIC
LANGUAGE plpgsql
AS $$
DECLARE 
v_rating NUMERIC;
BEGIN 
SELECT AVG(b.rating )
FROM bookings b
INTO v_rating
JOIN sessions s
ON b.session_id = s.session_id
WHERE s.trainer_id=p_trainer_id;

RETURN v_rating;
END;
$$;
SELECT avg_rating_by_trainer(1);


--calculate_loyalty_points

CREATE OR REPLACE FUNCTION calculate_loyalty_points(p_member_id INT)
RETURNS INT AS $$
DECLARE
    v_points INT;
BEGIN
    SELECT COUNT(*)
    INTO v_points
    FROM bookings
    WHERE member_id = p_member_id
    AND rating = 5;

    RETURN v_points;
END;
$$ LANGUAGE plpgsql;

--Phase 4: Procedures
--one 
SELECT * FROM bookings;
CREATE OR REPLACE PROCEDURE add_new_booking(p_member_id INT, p_session_id INT)
LANGUAGE plpgsql
AS $$
BEGIN 
   INSERT INTO bookings(member_id, session_id, rating, comment_)
    VALUES(p_member_id, p_session_id, NULL, NULL);
END;
$$;

CALL add_new_booking(1,3);

--Phase 5: Error Handling & RECORD Variables
--ONE

DO $$
DECLARE 
v_session RECORD;
BEGIN
FOR v_session IN
SELECT session_date,room, trainer_id
FROM sessions
 WHERE class_id = 1
LOOP 
RAISE NOTICE 'Date: %, Room: %, Trainer: %',
            v_session.session_date,
            v_session.room,
            v_session.trainer_id;
END LOOP;
END;
$$;

--TOW
CREATE OR REPLACE PROCEDURE add_new_booking(
    p_member_id INT,
    p_session_id INT
)
LANGUAGE plpgsql
AS $$
BEGIN
    INSERT INTO bookings (member_id, session_id, rating, comment)
    VALUES (p_member_id, p_session_id, NULL, NULL);

    RAISE NOTICE 'Booking added successfully.';

EXCEPTION
    WHEN foreign_key_violation THEN
        RAISE NOTICE 'Invalid member ID or session ID. Booking was not added.';

    WHEN OTHERS THEN
        RAISE NOTICE 'An error occurred: %', SQLERRM;
END;
$$;
CALL add_new_booking(1, 2);
CALL add_new_booking(1, 999);

--Phase 6
--one
CREATE OR REPLACE FUNCTION get_member_by_email(
    v_email TEXT,
    OUT p_member_id INT,
    OUT p_first_name TEXT,
    OUT p_last_name TEXT,
    OUT p_phone TEXT,
    OUT p_email_out TEXT

)
LANGUAGE plpgsql
AS $$
BEGIN
   SELECT member_id,
           first_name,
           last_name,
           phone,
           email
    INTO p_member_id,
         p_first_name,
         p_last_name,
         p_phone,
         p_email_out
    FROM members
    WHERE email = v_email;
	  IF NOT FOUND THEN
        RAISE EXCEPTION 'Member not found';
    END IF;
END;
$$;
SELECT * FROM get_member_by_email('esraa@gmail.com');

--Tow
CREATE OR REPLACE FUNCTION is_valid_rating(p_rating INT)
RETURNS BOOLEAN
LANGUAGE plpgsql
AS $$
BEGIN
    IF p_rating BETWEEN 1 AND 5 THEN
        RETURN TRUE;
    ELSE
        RETURN FALSE;
    END IF;
END;
$$;
SELECT is_valid_rating(4);

--Phase 7:
--one
DO $$

BEGIN
INSERT INTO trainers(
first_name,
last_name,
email,
years_experience

) 
VALUES(
'ESRAA', 'YAHYA', 'yousef@gmail.com', 4
);
EXCEPTION
WHEN unique_violation THEN
 RAISE NOTICE 'This email already exists. Please use a different email.';
END;
$$;
SELECT email FROM members;
SELECT * FROM bookings;
SELECT session_id FROM sessions;


--tow

DO $$
BEGIN 
INSERT INTO bookings(
booking_date,
rating,
comment_,
member_id,
session_id
)
VALUES (
'2026-08-03', 5,'very good',1,21

);
EXCEPTION
WHEN foreign_key_violation THEN 
RAISE NOTICE 'a session_id that does not exist';
END;
$$;
--Phase 9:
CREATE OR REPLACE FUNCTION validate_rating()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF NEW.rating IS NOT NULL
       AND (NEW.rating < 1 OR NEW.rating > 5) THEN
        RAISE EXCEPTION 'Rating must be between 1 and 5.';
    END IF;

    RETURN NEW;
END;
$$;
CREATE TRIGGER rating_validation_trigger
BEFORE INSERT OR UPDATE
ON bookings
FOR EACH ROW
EXECUTE FUNCTION validate_rating();
--B
CREATE OR REPLACE FUNCTION prevent_rating_update()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF OLD.rating IS NOT NULL
       AND NEW.rating <> OLD.rating THEN
        RAISE EXCEPTION 'Rating can only be updated once.';
    END IF;

    RETURN NEW;
END;
$$;


CREATE TRIGGER prevent_rating_update_trigger
BEFORE UPDATE
ON bookings
FOR EACH ROW
EXECUTE FUNCTION prevent_rating_update();


--Phase 10: Audit Logging


CREATE TABLE audit_log (
    log_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    operation VARCHAR(10),
    booking_id INT,
    action_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE OR REPLACE FUNCTION booking_audit()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN

        INSERT INTO audit_log(operation, booking_id)
        VALUES ('INSERT', NEW.booking_id);

        RETURN NEW;

    ELSIF TG_OP = 'UPDATE' THEN

        INSERT INTO audit_log(operation, booking_id)
        VALUES ('UPDATE', NEW.booking_id);

        RETURN NEW;

    ELSIF TG_OP = 'DELETE' THEN

        INSERT INTO audit_log(operation, booking_id)
        VALUES ('DELETE', OLD.booking_id);

        RETURN OLD;

    END IF;
END;
$$;


CREATE TRIGGER booking_audit_trigger
AFTER INSERT OR UPDATE OR DELETE
ON bookings
FOR EACH ROW
EXECUTE FUNCTION booking_audit();


--FAINALY :))


CREATE OR REPLACE FUNCTION increase_loyalty_level()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN

    IF OLD.rating IS NULL 
       AND NEW.rating IS NOT NULL THEN

        UPDATE members
        SET loyalty_level = LEAST(loyalty_level + 1, 5)
        WHERE member_id = NEW.member_id;

    END IF;

    RETURN NEW;

END;
$$;


