/* ==========================================================================
   design_lab1_starter.sql
   CIS 4720 Database Management and SQL
   Design Lab 1, From a Spreadsheet to Tables

   WHAT THIS FILE IS
   The campus tutoring center keeps its records in a spreadsheet. This file
   loads that spreadsheet into a table called tutoring_sheet, exactly as the
   center keeps it, and has a numbered heading for every step of the lab.

   HOW TO RUN IT
   One statement at a time. Put the cursor on it and press Ctrl + E twice.

   LABELING AND COMMENTING IS REQUIRED
   Above every statement you write, put a short comment in your own words
   saying what it does. Some steps also ask you to answer a question in a
   comment. The comments are graded.
   ========================================================================== */


-- =================================================================
-- SETUP. Run these three first, one at a time, while you are still
-- connected to information_schema.
-- =================================================================

-- every schema on this server. tutoring_db will not be in the list yet.
DROP DATABASE IF EXISTS tutoring_db;
show databases;

-- make yours. IF NOT EXISTS means it is safe to run twice.
create database if not exists tutoring_db;

-- switch into it, so everything below lands in the right place.
use tutoring_db;


-- ======================================================================
-- THE SPREADSHEET. One row per tutoring session. Look at the students
-- column: every student who came is crammed into one cell.
-- ======================================================================

CREATE TABLE tutoring_sheet (
    session_id   INT,
    session_date DATE,
    room         VARCHAR(10),
    tutor_id     INT,
    tutor_name   VARCHAR(40),
    tutor_email  VARCHAR(60),
    course_code  VARCHAR(10),
    course_title VARCHAR(40),
    students     VARCHAR(200)
);
INSERT INTO tutoring_sheet VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', '1001 Ana Lopez (CIS), 1003 Chloe Nguyen (CIS)');
INSERT INTO tutoring_sheet VALUES (102, '2026-09-08', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', '1002 Ben Ortiz (Accounting)');
INSERT INTO tutoring_sheet VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', '1001 Ana Lopez (CIS), 1004 Dev Patel (Biology), 1005 Elena Ruiz (Undeclared)');
INSERT INTO tutoring_sheet VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', '1002 Ben Ortiz (Accounting), 1005 Elena Ruiz (Undeclared)');
INSERT INTO tutoring_sheet VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', '1003 Chloe Nguyen (CIS), 1004 Dev Patel (Biology)');
INSERT INTO tutoring_sheet VALUES (106, '2026-09-22', 'LIB 114', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', '1001 Ana Lopez (CIS)');

-- CHECK. Six rows, sessions 101 to 106.
SELECT * FROM tutoring_sheet;


-- ######################################################################
-- YOUR DESIGN LAB 1 WORK STARTS BELOW THIS LINE
--
-- LABELING AND COMMENTING IS REQUIRED. It is worth a full point.
-- ######################################################################


-- =================================================================
-- STEP 3. Ask the spreadsheet two questions
--
-- Copy the queries from the handout. Answer the question in a comment.
-- =================================================================

-- how many sessions did Ana come to? search inside the text
SELECT COUNT(*) FROM tutoring_sheet WHERE students LIKE '%Ana Lopez%';

-- how many student visits were there in total?
SELECT COUNT(*) FROM tutoring_sheet;
-- count can not see student because the student column holds a list because the database see one value per row, not one value per student


-- =================================================================
-- STEP 4. First normal form, one value per cell
--
-- Write the CREATE TABLE. Then run the DATA FOR STEP 4 block below it.
-- =================================================================

-- Create a table Fix by giving all students their first row
CREATE TABLE tutoring_1nf (
    session_id   INT NOT NULL,
    session_date DATE,
    room         VARCHAR(10),
    tutor_id     INT,
    tutor_name   VARCHAR(40),
    tutor_email  VARCHAR(60),
    course_code  VARCHAR(10),
    course_title VARCHAR(40),
    student_id   INT,
    student_name VARCHAR(40),
    student_major        VARCHAR(20),
    rating       INT CHECK (rating BETWEEN 1 and 5),
    PRIMARY KEY (session_id, student_id)    
);

-- list all tabels in tutoring_db to verify that tutoring_1nf was created
show full tables;
-- ----------------------------------------------------------------------
-- DATA FOR STEP 4. Run these eleven INSERTs AFTER your CREATE TABLE for
-- tutoring_1nf. They only work if your columns are in the same order as
-- the table in the handout. One row per student per session.
-- ----------------------------------------------------------------------

INSERT INTO tutoring_1nf VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1001, 'Ana Lopez', 'CIS', 5);
INSERT INTO tutoring_1nf VALUES (101, '2026-09-08', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1003, 'Chloe Nguyen', 'CIS', 4);
INSERT INTO tutoring_1nf VALUES (102, '2026-09-08', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1002, 'Ben Ortiz', 'Accounting', 3);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1001, 'Ana Lopez', 'CIS', 4);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1004, 'Dev Patel', 'Biology', 5);
INSERT INTO tutoring_1nf VALUES (103, '2026-09-10', 'LIB 110', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'MATH 1600', 'Statistics', 1005, 'Elena Ruiz', 'Undeclared', 2);
INSERT INTO tutoring_1nf VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1002, 'Ben Ortiz', 'Accounting', 4);
INSERT INTO tutoring_1nf VALUES (104, '2026-09-15', 'LIB 112', 502, 'Omar Haddad', 'omar.haddad@tutor.edu', 'ACC 2100', 'Financial Accounting', 1005, 'Elena Ruiz', 'Undeclared', 3);
INSERT INTO tutoring_1nf VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', 1003, 'Chloe Nguyen', 'CIS', 5);
INSERT INTO tutoring_1nf VALUES (105, '2026-09-17', 'LIB 110', 503, 'Priya Shah', 'priya.shah@tutor.edu', 'CIS 2000', 'Information Systems', 1004, 'Dev Patel', 'Biology', 4);
INSERT INTO tutoring_1nf VALUES (106, '2026-09-22', 'LIB 114', 501, 'Maya Chen', 'maya.chen@tutor.edu', 'CIS 2000', 'Information Systems', 1001, 'Ana Lopez', 'CIS', 5);
--check the rows in tutor 1nf
SELECT * FROM tutoring_1nf;
SELECT student_name, COUNT(*) AS session FROM tutoring_1nf GROUP BY student_name ORDER BY student_name;

-- =================================================================
-- STEP 5. Make a copy to break
-- =================================================================
-- copy table turoring inf as anomaly
CREATE TABLE anomaly_copy AS SELECT * FROM tutoring_1nf;
-- count all rows in anomaly_copy to verify that it has the same number of rows as tutoring_1nf
SELECT COUNT(*) FROM anomaly_copy;



-- =================================================================
-- STEP 6. The update problem
--
-- Copy the UPDATE from the handout. Answer the question in a comment.
-- =================================================================

-- update anomly_copy 
UPDATE anomaly_copy
SET tutor_email = 'maya.chen@campus.edu'
WHERE session_id = 101;

SELECT DISTINCT tutor_id, tutor_name, tutor_email
FROM anomaly_copy
WHERE tutor_id = 501;


-- Which email is correct, and how would anyone reading the table know?
-- Maya's new email ('maya.chen@campus.edu') is correct for her current status, but because her email is redundantly stored across 6 rows, only the rows updated (session 101) reflect it, while her other rows still show the old email ('maya.chen@tutor.edu'). Anyone reading the table has no way of knowing which one is valid without external verification.


-- =================================================================
-- STEP 7. The insert problem
--
-- Write the INSERT. Copy the error into a comment.
-- =================================================================

-- insert a course withouth a sessio/student which fails due to session id and student id
INSERT INTO anomaly_copy (course_code, course_title) 
VALUES ('CIS 4720', 'Database Management');
-- Error: Field 'session_id' doesn't have a default value

-- =================================================================
-- STEP 8. The delete problem
--
-- Write the DELETE and the check. Answer the question in a comment.
-- =================================================================
-- delete all rows for session 103 from anoly_copy
DELETE FROM anomaly_copy WHERE session_id = 103;
-- check which courses still exist in anomaly_copy
SELECT DISTINCT course_code, course_title 
FROM anomaly_copy;
-- we delete tutoring session 103 because it was inputted wrong. WHen course detial were directlt into session rows caused a delete in that session which also deleted the only record that the course for Math ever existed in teh database.


-- =================================================================
-- STEP 9. Find the dependencies, and design third normal form
--
-- Answer in comments. Use the template in the handout.
-- =================================================================

-- Test the dependicies for student attributes 
SELECT student_id,
       COUNT(DISTINCT student_name) AS names,
       COUNT(DISTINCT student_major) AS majors
FROM tutoring_1nf
GROUP BY student_id;
-- Functional Dependencies (Composite Key: session_id, student_id)
-- Column         | Determined by                | Kind
-- session_date   | session_id                   | Partial: needs only part of the key
-- tutor_name     | tutor_id                     | Transitive: session_id determines tutor_id, which determines tutor_name
-- room           | session_id                   | Partial: depends only on session_id, part of the composite key
-- tutor_id       | session_id                   | Partial: depends only on session_id, part of the composite key
-- tutor_email    | tutor_id                     | Transitive: session_id determines tutor_id, which determines tutor_email
-- course_code    | session_id                   | Partial: depends only on session_id, part of the composite key
-- course_title   | course_code                  | Transitive: session_id determines course_code, which determines course_title
-- student_name   | student_id                   | Partial: depends only on student_id, part of the composite key
-- student_major  | student_id                   | Partial: depends only on student_id, part of the composite key
-- rating         | session_id, student_id       | Full: depends on the whole composite key

-- the session table still contains dependencies as in the tutor id,name, email and course code, title which all must be split into diffrent ttutor and course tables.


-- =================================================================
-- STEP 10. Build the five tables
--
-- Order matters: a table that is pointed at must exist first.
-- =================================================================

--Student table 
CREATE TABLE student (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(40) NOT NULL,
    student_major VARCHAR(30)
);
-- tutor table
CREATE TABLE tutor (
    tutor_id INT PRIMARY KEY,
    tutor_name VARCHAR(40) NOT NULL,
    tutor_email VARCHAR(60) UNIQUE
);
-- course table
CREATE TABLE course (
    course_code VARCHAR(10) PRIMARY KEY,
    course_title VARCHAR(40) NOT NULL
);
-- session table
CREATE TABLE session (
    session_id INT PRIMARY KEY,
    session_date DATE NOT NULL,
    room VARCHAR(10),
    tutor_id INT NOT NULL,
    course_code VARCHAR(10) NOT NULL,
    FOREIGN KEY (tutor_id) REFERENCES tutor(tutor_id),
    FOREIGN KEY (course_code) REFERENCES course(course_code)
);
-- attendance table
CREATE TABLE attendance (
    session_id INT NOT NULL,
    student_id INT NOT NULL,
    rating INT,
    PRIMARY KEY (session_id, student_id),
    FOREIGN KEY (session_id) REFERENCES session(session_id),
    FOREIGN KEY (student_id) REFERENCES student(student_id)
);
-- =================================================================
-- STEP 11. Load the five tables from tutoring_1nf
-- =================================================================

-- student load
INSERT INTO student (student_id, student_name, student_major)
SELECT DISTINCT student_id, student_name, student_major
FROM tutoring_1nf;

-- tutor load
INSERT INTO tutor (tutor_id, tutor_name, tutor_email)
SELECT DISTINCT tutor_id, tutor_name, tutor_email
FROM tutoring_1nf;

-- course load
INSERT INTO course (course_code, course_title)
SELECT DISTINCT course_code, course_title
FROM tutoring_1nf;

-- session load
INSERT INTO session (session_id, session_date, room, tutor_id, course_code)
SELECT DISTINCT session_id, session_date, room, tutor_id, course_code
FROM tutoring_1nf;

-- attendance load
INSERT INTO attendance (session_id, student_id, rating)
SELECT session_id, student_id, rating
FROM tutoring_1nf;
-- =================================================================
-- STEP 12. Put the spreadsheet back together
--
-- Copy the view and the check from the handout.
-- =================================================================

--- create view to rebuild the 1NF shape from the five normalized tables
CREATE VIEW tutoring_rebuilt AS
SELECT se.session_id, se.session_date, se.room,
t.tutor_id, t.tutor_name, t.tutor_email,
c.course_code, c.course_title,
st.student_id, st.student_name, st.student_major,
a.rating
FROM attendance a
JOIN session se ON a.session_id = se.session_id
JOIN tutor t ON se.tutor_id = t.tutor_id
JOIN course c ON se.course_code = c.course_code
JOIN student st ON a.student_id = st.student_id;

-- how many rows match tutoring_1nf on every column?
SELECT COUNT(*)
FROM tutoring_1nf o
JOIN tutoring_rebuilt r
ON o.session_id = r.session_id AND o.student_id = r.student_id
WHERE o.session_date = r.session_date AND o.room = r.room
AND o.tutor_email = r.tutor_email AND o.course_title = r.course_title
AND o.student_name = r.student_name AND o.student_major = r.student_major
AND o.rating = r.rating;
-- =================================================================
-- STEP 13. Show the three problems are gone
-- =================================================================

-- update amaya email in tutor table
UPDATE tutor
SET tutor_email = 'maya.chen@campus.edu'
WHERE tutor_id = 501;
-- check to see if email shown for tutor 501 in tutoring_rebuilt is correct
SELECT DISTINCT tutor_email
FROM tutoring_rebuilt
WHERE tutor_id = 501;
-- The update problem is gone because each tutor's email is stored once in the tutor table and immediately reflected across all sessions in the view.
--insert a new course into the course table without needing a session or student
INSERT INTO course (course_code, course_title)
VALUES ('CIS 4720', 'Database Management');
-- The insert problem is gone because courses have their own table with course_code as the primary key rather than requiring a session and student first.
-- Delete Problem Check
DELETE FROM session
WHERE session_id = 103;
-- The delete problem is gone because courses live in their own table separate from sessions and foreign keys protect attendance records from being orphaned.


-- =================================================================
-- STEP 14 and 15. Push to GitHub and submit the URL
--
-- Nothing to write here. Follow the handout.
-- =================================================================

-- your comment goes here
-- your statements go here
