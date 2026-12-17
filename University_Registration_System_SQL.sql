

-- ============================================================================
-- ABC University Course Registration System
-- Purpose : Task 4 - SQL Database Creation, CRUD Operations, and Queries
-- DBMS    : MySQL 8.0
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 0. DATABASE SETUP
-- Create the database if it does not exist and select it for use.
-- ----------------------------------------------------------------------------
CREATE DATABASE IF NOT EXISTS abc_university;
USE abc_university;

-- Drop existing tables in reverse dependency order (child tables first,
-- parent tables last) so this script can be re-run cleanly without FK errors.
DROP TABLE IF EXISTS Result;
DROP TABLE IF EXISTS Registration;
DROP TABLE IF EXISTS Semester;
DROP TABLE IF EXISTS Course;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Lecturer;
DROP TABLE IF EXISTS Department;


-- ============================================================================
-- 1. CREATE TABLES (DDL - Data Definition Language)
-- Defines all 7 required entities, Primary Keys (PK), Foreign Keys (FK),
-- data types, and NOT NULL / UNIQUE constraints.
-- ============================================================================

-- Table 1: Department
-- Stores academic departments offered by ABC University.
CREATE TABLE Department (
    department_id INT PRIMARY KEY,                 -- Unique ID for each department
    department_name VARCHAR(100) NOT NULL UNIQUE   -- Department name (required & unique)
);

-- Table 2: Lecturer
-- Stores lecturer details and links each lecturer to a department.
CREATE TABLE Lecturer (
    lecturer_id INT PRIMARY KEY,                   -- Unique ID for each lecturer
    lecturer_first_name VARCHAR(50) NOT NULL,      -- Lecturer's first name (required)
    lecturer_last_name VARCHAR(50) NOT NULL,       -- Lecturer's last name (required)
    email VARCHAR(100) NOT NULL UNIQUE,            -- University email (required & unique)
    department_id INT NOT NULL,                    -- FK linking to Department
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Table 3: Student
-- Stores student profiles and links each student to their home department.
CREATE TABLE Student (
    student_id INT PRIMARY KEY,                    -- Unique ID for each student
    student_first_name VARCHAR(50) NOT NULL,       -- Student's first name (required)
    student_last_name VARCHAR(50) NOT NULL,        -- Student's last name (required)
    email VARCHAR(100) NOT NULL UNIQUE,            -- Student email (required & unique)
    department_id INT NOT NULL,                    -- FK linking to Department
    FOREIGN KEY (department_id) REFERENCES Department(department_id)
);

-- Table 4: Course
-- Stores course catalog details, credit weight, department, and assigned lecturer.
CREATE TABLE Course (
    course_id INT PRIMARY KEY,                     -- Unique ID for each course
    course_code VARCHAR(20) NOT NULL UNIQUE,       -- Short code e.g., COMP101 (required & unique)
    course_name VARCHAR(100) NOT NULL,             -- Full course title (required)
    credits INT NOT NULL,                          -- Credit value (required)
    department_id INT NOT NULL,                    -- FK linking to offering Department
    lecturer_id INT NOT NULL,                      -- FK linking to assigned Lecturer
    FOREIGN KEY (department_id) REFERENCES Department(department_id),
    FOREIGN KEY (lecturer_id) REFERENCES Lecturer(lecturer_id)
);

-- Table 5: Semester
-- Stores academic terms and their start/end dates.
CREATE TABLE Semester (
    semester_id INT PRIMARY KEY,                   -- Unique ID for each semester
    semester_name VARCHAR(20) NOT NULL UNIQUE,     -- Term label e.g., 2026-S1 (required & unique)
    start_date DATE NOT NULL,                      -- Semester start date
    end_date DATE NOT NULL                         -- Semester end date
);

-- Table 6: Registration
-- Junction/bridge entity resolving the Many-to-Many relationship between
-- Students and Courses across Semesters.
CREATE TABLE Registration (
    registration_id INT PRIMARY KEY,               -- Unique ID for each registration
    student_id INT NOT NULL,                       -- FK linking to Student
    course_id INT NOT NULL,                        -- FK linking to Course
    semester_id INT NOT NULL,                      -- FK linking to Semester
    registration_date DATE NOT NULL,               -- Date student registered
    status VARCHAR(20) NOT NULL,                   -- Registration status (e.g., Active, Dropped)
    FOREIGN KEY (student_id) REFERENCES Student(student_id),
    FOREIGN KEY (course_id) REFERENCES Course(course_id),
    FOREIGN KEY (semester_id) REFERENCES Semester(semester_id)
);

-- Table 7: Result
-- Stores numeric scores and letter grades for completed registrations.
CREATE TABLE Result (
    result_id INT PRIMARY KEY,                     -- Unique ID for each result record
    registration_id INT NOT NULL,                  -- FK linking to Registration
    score DECIMAL(5,2) NOT NULL,                   -- Numeric mark (up to 100.00)
    grade VARCHAR(5) NOT NULL,                     -- Letter grade (e.g., A, A+, A-)
    FOREIGN KEY (registration_id) REFERENCES Registration(registration_id)
);


-- ============================================================================
-- 2. INSERT RECORDS (DML - Create)
-- Parent tables (Department, Lecturer, Student, Course, Semester) must be
-- populated BEFORE child tables (Registration, Result) to satisfy FKs.
-- ============================================================================

-- Insert sample departments
INSERT INTO Department (department_id, department_name) VALUES
(1, 'Computing'),
(2, 'Business');

-- Insert sample lecturers assigned to departments 1 and 2
INSERT INTO Lecturer (lecturer_id, lecturer_first_name, lecturer_last_name, email, department_id) VALUES
(101, 'Alan', 'Turing', 'alan@abc.edu', 1),
(102, 'Peter', 'Drucker', 'peter@abc.edu', 2);

-- Insert sample students enrolled in departments 1 and 2
INSERT INTO Student (student_id, student_first_name, student_last_name, email, department_id) VALUES
(1001, 'Alice', 'Smith', 'alice@abc.edu', 1),
(1002, 'Bob', 'Jones', 'bob@abc.edu', 2),
(1003, 'Charlie', 'Brown', 'charlie@abc.edu', 1);

-- Insert sample courses with distinct credit values so ORDER BY is clearly visible
INSERT INTO Course (course_id, course_code, course_name, credits, department_id, lecturer_id) VALUES
(201, 'COMP101', 'Intro to Programming', 4, 1, 101),
(202, 'BUS200', 'Marketing Basics', 3, 2, 102);

-- Insert academic semesters
INSERT INTO Semester (semester_id, semester_name, start_date, end_date) VALUES
(1, '2026-S1', '2026-02-15', '2026-06-30'),
(2, '2026-S2', '2026-07-15', '2026-11-30');

-- Insert course registrations linking students, courses, and semesters
INSERT INTO Registration (registration_id, student_id, course_id, semester_id, registration_date, status) VALUES
(301, 1001, 201, 1, '2026-02-01', 'Active'),
(302, 1002, 202, 1, '2026-02-02', 'Active'),
(303, 1003, 201, 1, '2026-02-03', 'Active'),
(304, 1001, 202, 2, '2026-07-01', 'Active');

-- Insert exam/course results for registrations 301 and 303
-- (Registration 302 has no result, allowing it to be safely deleted later)
INSERT INTO Result (result_id, registration_id, score, grade) VALUES
(401, 301, 85.50, 'A'),
(402, 303, 92.25, 'A+');


-- ============================================================================
-- 3. UPDATE RECORDS (DML - Update)
-- Always include a WHERE clause targeting the Primary Key to prevent
-- accidentally overwriting every row in the table.
-- ============================================================================

-- Update Alice Smith's email address
UPDATE Student
SET email = 'alice.new@abc.edu'
WHERE student_id = 1001;

-- Verify student email update
SELECT student_id, student_first_name, student_last_name, email
FROM Student
WHERE student_id = 1001;

-- Update registration 304 status from 'Active' to 'Dropped'
UPDATE Registration
SET status = 'Dropped'
WHERE registration_id = 304;

-- Verify registration status update
SELECT registration_id, student_id, course_id, status
FROM Registration
WHERE registration_id = 304;

-- Update result 401 score and letter grade after review
UPDATE Result
SET score = 88.00, grade = 'A-'
WHERE result_id = 401;

-- Verify result update
SELECT result_id, registration_id, score, grade
FROM Result
WHERE result_id = 401;


-- ============================================================================
-- 4. DELETE RECORDS (DML - Delete)
-- Safely remove an invalid registration record using its Primary Key.
-- Note: Registration 302 has no dependent Result records, so deletion succeeds.
-- ============================================================================

-- Check the record before deleting
SELECT * FROM Registration
WHERE registration_id = 302;

-- Delete the invalid registration record
DELETE FROM Registration
WHERE registration_id = 302;

-- Confirm deletion (should return 0 rows)
SELECT * FROM Registration
WHERE registration_id = 302;


-- ============================================================================
-- 5. RETRIEVE, FILTER, SORT, LIMIT, AND JOINS (DQL - Read)
-- Demonstrates single-table queries, filtering, sorting, row limiting,
-- and multi-table relationships using INNER JOIN and LEFT JOIN.
-- ============================================================================

-- 5A. Retrieve all student records
SELECT student_id, student_first_name, student_last_name, email, department_id
FROM Student;

-- 5B. Retrieve all course records
SELECT course_id, course_code, course_name, credits, department_id, lecturer_id
FROM Course;

-- 5C. Retrieve all registration details
SELECT registration_id, student_id, course_id, semester_id, registration_date, status
FROM Registration;

-- 5D. Filtering (WHERE): Show only 'Active' registrations
SELECT registration_id, student_id, course_id, semester_id, status
FROM Registration
WHERE status = 'Active';

-- 5E. Sorting (ORDER BY): Show courses ordered from highest to lowest credits
SELECT course_code, course_name, credits
FROM Course
ORDER BY credits DESC;

-- 5F. Limiting (LIMIT): Retrieve the top 1 highest student score
SELECT
    r.score,
    r.grade,
    s.student_first_name,
    s.student_last_name
FROM Result r
INNER JOIN Registration reg ON r.registration_id = reg.registration_id
INNER JOIN Student s ON reg.student_id = s.student_id
ORDER BY r.score DESC
LIMIT 1;

-- 5G. INNER JOIN: Combine Student, Registration, Course, and Semester
-- Returns only students who currently have matching registration records.
SELECT
    s.student_first_name AS StudentFirstName,
    s.student_last_name AS StudentLastName,
    c.course_code,
    c.course_name,
    sem.semester_name,
    reg.status
FROM Student s
INNER JOIN Registration reg ON s.student_id = reg.student_id
INNER JOIN Course c ON reg.course_id = c.course_id
INNER JOIN Semester sem ON reg.semester_id = sem.semester_id
ORDER BY s.student_id ASC;

-- 5H. LEFT JOIN: Show ALL students and their registration status
-- Bob Jones (student_id 1002) still appears with NULL registration fields
-- because his only registration (302) was deleted in Section 4.
SELECT
    s.student_id,
    s.student_first_name,
    s.student_last_name,
    reg.registration_id,
    reg.status
FROM Student s
LEFT JOIN Registration reg ON s.student_id = reg.student_id
ORDER BY s.student_id ASC;