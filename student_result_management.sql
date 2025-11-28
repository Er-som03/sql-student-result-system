-- DATABASE + TABLE CREATION
CREATE DATABASE StudentResultDB;
USE StudentResultDB;

CREATE TABLE Students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    department VARCHAR(30),
    year INT
);

CREATE TABLE Subjects (
    subject_id INT PRIMARY KEY,
    subject_name VARCHAR(50)
);

CREATE TABLE Marks (
    mark_id INT PRIMARY KEY,
    student_id INT,
    subject_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES Students(student_id),
    FOREIGN KEY (subject_id) REFERENCES Subjects(subject_id)
);

-- INSERT SAMPLE DATA
INSERT INTO Students VALUES
(1, 'Rahul', 'CSE', 3),
(2, 'Anita', 'ECE', 2),
(3, 'Suman', 'CSE', 4),
(4, 'Rohit', 'IT', 3);

INSERT INTO Subjects VALUES
(101, 'DBMS'),
(102, 'OS'),
(103, 'CN');

INSERT INTO Marks VALUES
(1, 1, 101, 85),
(2, 1, 102, 78),
(3, 1, 103, 90),
(4, 2, 101, 66),
(5, 2, 102, 72),
(6, 3, 101, 88),
(7, 3, 103, 91),
(8, 4, 102, 70);
-- Total marks of each student

SELECT s.student_id, s.name, SUM(m.marks) AS total_marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.name;

-- Average marks subject-wise
SELECT sub.subject_name, AVG(m.marks) AS avg_marks
FROM Subjects sub
JOIN Marks m ON sub.subject_id = m.subject_id
GROUP BY sub.subject_name;

-- Topper Student
SELECT s.name, SUM(m.marks) AS total
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
GROUP BY s.name
ORDER BY total DESC
LIMIT 1

-- Students who failed marks < 40
SELECT DISTINCT s.name
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
WHERE m.marks < 40;

-- Use of Subquery
SELECT name 
FROM Students 
WHERE student_id IN (
    SELECT student_id 
    FROM Marks 
    WHERE marks > 85
);

-- Use of View
CREATE VIEW StudentPerformance AS
SELECT s.name, sub.subject_name, m.marks
FROM Students s
JOIN Marks m ON s.student_id = m.student_id
JOIN Subjects sub ON m.subject_id = sub.subject_id;
