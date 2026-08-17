CREATE TABLE members (
    member_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20),
    street VARCHAR(100),
    city VARCHAR(50),
    country VARCHAR(50),
    join_date DATE NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'active'
        CHECK (status IN ('active', 'inactive'))
);
CREATE TABLE trainers (
    trainer_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR(20) NOT NULL,
    last_name VARCHAR(20) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    years_experience INT NOT NULL,
    mentor_id INT,
    FOREIGN KEY (mentor_id) REFERENCES trainers(trainer_id)
);
CREATE TABLE categories (
    category_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    description VARCHAR(200)
);
CREATE TABLE classes (
    class_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    class_name VARCHAR(100) NOT NULL,
    duration INT NOT NULL,
    category_id INT NOT NULL,

    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);
CREATE TABLE sessions (
    session_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    session_date DATE NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL,
    room VARCHAR(30) NOT NULL,
    class_id INT NOT NULL,
    trainer_id INT NOT NULL,

    FOREIGN KEY (class_id) REFERENCES classes(class_id),
    FOREIGN KEY (trainer_id) REFERENCES trainers(trainer_id)
);
CREATE TABLE bookings (
    booking_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    booking_date DATE NOT NULL DEFAULT CURRENT_DATE,
    rating INT,
    comment VARCHAR(500),
    member_id INT NOT NULL,
    session_id INT NOT NULL,

    FOREIGN KEY (member_id) REFERENCES members(member_id),
    FOREIGN KEY (session_id) REFERENCES sessions(session_id),

    CHECK (rating BETWEEN 1 AND 5)
);

ALTER TABLE members
ADD COLUMN loyalty_points INT DEFAULT 0;


ALTER TABLE members
ALTER COLUMN phone TYPE VARCHAR(30);




ALTER TABLE bookings
RENAME COLUMN comment TO comment_;
select * FROM members;

INSERT INTO members 
(first_name, last_name, email, phone, street, city, country, join_date, status, loyalty_points)
VALUES
('Ahmad', 'Ali', 'ahmad.ali@gmail.com', '0799000001', 'Main St', 'Amman', 'Jordan', '2025-01-10', 'active', 100),

('Sara', 'Khaled', 'sara.khaled@gmail.com', '0799000002', 'Garden St', 'Amman', 'Jordan', '2025-02-15', 'active', 250),

('Lina', 'Omar', 'lina.omar@gmail.com', '0799000003', 'University St', 'Irbid', 'Jordan', '2025-03-01', 'active', 50),

('Mohammad', 'Hassan', 'mohammad.hassan@gmail.com', '0799000004', 'Airport St', 'Amman', 'Jordan', '2025-04-12', 'inactive', 0),

('Noor', 'Samir', 'noor.samir@gmail.com', '0799000005', 'Rainbow St', 'Amman', 'Jordan', '2025-05-20', 'active', 300);

INSERT INTO members 
(first_name, last_name, email, phone, street, city, country, join_date, status, loyalty_points)
VALUES
('Rami', 'Hassan', 'rami@gmail.com', '0799000006', 'Street 1', 'Amman', 'Jordan', '2025-06-01', 'active', 100),

('Dana', 'Ali', 'dana@gmail.com', '0799000007', 'Street 2', 'Zarqa', 'Jordan', '2025-06-10', 'active', 50),

('Yousef', 'Khalil', 'yousef@gmail.com', '0799000008', 'Street 3', 'Amman', 'Jordan', '2025-07-01', 'active', 200),

('Hala', 'Omar', 'hala@gmail.com', '0799000009', 'Street 4', 'Irbid', 'Jordan', '2025-07-15', 'inactive', 0),

('Kareem', 'Sami', 'kareem@gmail.com', '0799000010', 'Street 5', 'Amman', 'Jordan', '2025-08-01', 'active', 150);
UPDATE members
SET status = 'active'
WHERE member_id = 9;

INSERT INTO trainers
(first_name, last_name, email, years_experience)
VALUES
('Omar', 'Ahmad', 'omar.ahmad@fitzone.com', 15),

('Khaled', 'Ali', 'khaled.ali@fitzone.com', 10),

('Maya', 'Hassan', 'maya.hassan@fitzone.com', 8),

('Sara', 'Nabil', 'sara.nabil@fitzone.com', 6),

('Yousef', 'Samir', 'yousef.samir@fitzone.com', 5),

('Lina', 'Omar', 'lina.omar@fitzone.com', 4);
SELECT * FROM trainers;
UPDATE trainers 
SET mentor_id =1
WHERE trainer_id = 4 ;

INSERT INTO categories
(category_name, description)
VALUES
('Yoga', 'Yoga and flexibility training'),
('Cardio', 'Cardiovascular and endurance training'),
('Weightlifting', 'Strength and weightlifting training'),
('Boxing', 'Boxing and combat fitness'),
('Pilates', 'Pilates and core strength training');
SELECT * FROM categories;

INSERT INTO classes
(class_name, duration, category_id)
VALUES
('Morning Yoga', 60, 1),
('Power Yoga', 60, 1),
('Relaxing Yoga', 45, 1),

('Cardio Blast', 45, 2),
('HIIT Cardio', 50, 2),
('Cycling Workout', 60, 2),

('Beginner Weightlifting', 60, 3),
('Advanced Weightlifting', 75, 3),

('Boxing Basics', 60, 4),
('Advanced Boxing', 75, 4);
SELECT * FROM classes;

INSERT INTO sessions
(session_date, start_time, end_time, room, class_id, trainer_id)
VALUES
('2026-02-01', '09:00', '10:00', 'Room A', 1, 1),
('2026-02-03', '09:00', '10:00', 'Room A', 1, 2),

('2026-02-02', '11:00', '12:00', 'Room B', 2, 3),
('2026-02-05', '11:00', '12:00', 'Room B', 2, 4),

('2026-02-04', '17:00', '17:45', 'Room C', 3, 5),
('2026-02-07', '17:00', '17:45', 'Room C', 3, 6),

('2026-02-01', '10:00', '10:45', 'Room D', 4, 2),
('2026-02-04', '10:00', '10:45', 'Room D', 4, 3),

('2026-02-02', '18:00', '18:50', 'Room E', 5, 4),
('2026-02-06', '18:00', '18:50', 'Room E', 5, 5),

('2026-02-03', '16:00', '17:00', 'Room F', 6, 6),
('2026-02-08', '16:00', '17:00', 'Room F', 6, 1),

('2026-02-05', '09:00', '10:00', 'Room G', 7, 1),
('2026-02-09', '09:00', '10:00', 'Room G', 7, 2),

('2026-02-06', '15:00', '16:15', 'Room G', 8, 3),
('2026-02-10', '15:00', '16:15', 'Room G', 8, 4),

('2026-02-07', '12:00', '13:00', 'Room H', 9, 5),
('2026-02-11', '12:00', '13:00', 'Room H', 9, 6),

('2026-02-08', '19:00', '20:15', 'Room H', 10, 1),
('2026-02-12', '19:00', '20:15', 'Room H', 10, 2);
SELECT * FROM sessions;
SELECT COUNT(*) FROM categories;


INSERT INTO bookings
(booking_date, rating, comment_, member_id, session_id)
VALUES
('2026-01-25', 5, 'Excellent session!', 1, 1),
('2026-01-26', 4, 'Very good workout.', 1, 4),
('2026-01-27', 5, 'Great trainer and session.', 2, 2),
('2026-01-28', 4, 'I enjoyed the class.', 2, 5),
('2026-01-29', 3, 'Good but a little difficult.', 3, 3),
('2026-01-30', 5, 'Very relaxing session.', 3, 6),
('2026-02-01', 4, 'Good cardio workout.', 4, 7),
('2026-02-02', 5, 'Amazing class!', 4, 9),
('2026-02-03', 4, 'Great experience.', 5, 10),
('2026-02-04', 5, 'Very energetic session.', 5, 11),
('2026-02-05', 3, 'The session was okay.', 6, 12),
('2026-02-06', 4, 'Good workout.', 6, 13),
('2026-02-07', 5, 'Excellent trainer.', 7, 14),
('2026-02-08', 4, 'Very useful session.', 7, 15),
('2026-02-09', 5, 'I really enjoyed it.', 8, 16),
('2026-02-10', 3, 'It was a little challenging.', 8, 17),
('2026-02-11', 4, 'Good boxing class.', 9, 18),
('2026-02-12', 5, 'Excellent boxing session.', 9, 19),
('2026-02-13', NULL, NULL, 1, 20),
('2026-02-14', NULL, NULL, 2, 3);
SELECT * FROM bookings;
TRUNCATE TABLE bookings RESTART IDENTITY;

INSERT INTO bookings
(booking_date, rating, comment_, member_id, session_id)
VALUES
('2026-01-25', 5, 'Excellent session!', 1, 1),
('2026-01-26', 4, 'Very good workout.', 1, 4),
('2026-01-27', 5, 'Great trainer and session.', 2, 2),
('2026-01-28', 4, 'I enjoyed the class.', 2, 5),
('2026-01-29', 3, 'Good but a little difficult.', 3, 3),
('2026-01-30', 5, 'Very relaxing session.', 3, 6),
('2026-02-01', 4, 'Good cardio workout.', 4, 7),
('2026-02-02', 5, 'Amazing class!', 4, 9),
('2026-02-03', 4, 'Great experience.', 5, 10),
('2026-02-04', 5, 'Very energetic session.', 5, 11),
('2026-02-05', 3, 'The session was okay.', 6, 12),
('2026-02-06', 4, 'Good workout.', 6, 13),
('2026-02-07', 5, 'Excellent trainer.', 7, 14),
('2026-02-08', 4, 'Very useful session.', 7, 15),
('2026-02-09', 5, 'I really enjoyed it.', 8, 16),
('2026-02-10', 3, 'It was a little challenging.', 8, 17),
('2026-02-11', 4, 'Good boxing class.', 9, 18),
('2026-02-12', 5, 'Excellent boxing session.', 9, 19),
('2026-02-13', NULL, NULL, 1, 20),
('2026-02-14', NULL, NULL, 2, 3);


--Phase 5: SQL Fundamentals & DML

--Show all members (full name and email) ordered by join date ascending, using AS to alias the full name column.
SELECT  first_name || ' ' || last_name AS full_name,
    email
FROM members
ORDER BY join_date ASC;

--Show the distinct cities found in the members table.

SELECT DISTINCT city
FROM members;


--Show only the members whose status is 'active'.
SELECT *
FROM members
WHERE status = 'active';

--UPDATE a trainer's years of experience, using RETURNING to return the row after the update.
UPDATE trainers
SET years_experience = 12
WHERE trainer_id = 2
RETURNING *;


DELETE one dummy booking you inserted specifically for this purpose, using RETURNING to return the deleted row.


INSERT INTO bookings
(booking_date, rating, comment_, member_id, session_id)
VALUES
('2026-02-15', NULL, NULL, 1, 20)
RETURNING *;

 SELECT * FROM bookings;

 DELETE FROM bookings
WHERE booking_id = 21
RETURNING *;

--Create two users and assign their permissions as follows:
---- Create a read-only user:
--Create an operations manager user
CREATE USER readonly_user
WITH PASSWORD 'ReadOnly@2026_FZ!';

CREATE USER manager_user
WITH PASSWORD 'Manager@2026_FZ!';


--The user should be able to connect to the fitzone_db database and
--have read-only access to all tables in the public schema.


GRANT CONNECT ON DATABASE fitzone_gym
TO readonly_user;


GRANT USAGE ON SCHEMA public
TO readonly_user;

 
GRANT SELECT ON ALL TABLES IN SCHEMA public
TO readonly_user;

--Create a database user named manager_user with a secure password.
--Grant the user permission to view, add, and update records in all tables within the public schema.


GRANT CONNECT ON DATABASE fitzone_gym
TO manager_user;


GRANT USAGE ON SCHEMA public
TO manager_user;

GRANT SELECT, INSERT, UPDATE
ON ALL TABLES IN SCHEMA public
TO manager_user;

--
-- Revoke update permission from manager_user ( ANY Table ).



REVOKE UPDATE ON members
FROM manager_user;


/*--A Database Administrator (DBA) is responsible for managing database security and controlling user permissions.
For example, a read-only user may be given permission to view data for reporting purposes,
while an operations manager may be given permission to view, insert, and update records as part of their job.
If an employee changes roles or no longer needs a specific permission,
the DBA can revoke that permission to protect the database and prevent unauthorized changes..*/

--show every session with its class name and the responsible trainer's name.
SELECT
    s.session_id,
    c.class_name,
    t.first_name || ' ' || t.last_name AS trainer_name,
    s.session_date,
    s.start_time,
    s.end_time
FROM sessions s
INNER JOIN classes c
    ON s.class_id = c.class_id
INNER JOIN trainers t
    ON s.trainer_id = t.trainer_id;


-- show all members with their booking count, including members with zero bookings.

SELECT
    m.member_id,
    m.first_name || ' ' || m.last_name AS member_name,
    COUNT(b.booking_id) AS booking_count
FROM members m
LEFT JOIN bookings b
    ON m.member_id = b.member_id
GROUP BY
    m.member_id,
    m.first_name,
    m.last_name
ORDER BY m.member_id;







