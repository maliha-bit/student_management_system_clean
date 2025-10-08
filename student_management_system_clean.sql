CREATE DATABASE StudentDB;
USE StudentDB;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(50),
    credit INT
);

CREATE TABLE enrollments (
    enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    course_id INT,
    marks INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

INSERT INTO students (name, age, gender)
VALUES 
('Ayesha', 20, 'Female'),
('Rahim', 22, 'Male'),
('Karim', 21, 'Male'),
('Tania', 23, 'Female');

INSERT INTO courses (course_name, credit)
VALUES 
('Database Systems', 3),
('Operating Systems', 4),
('Networking', 3),
('Computer Architecture', 3);

INSERT INTO enrollments (student_id, course_id, marks)
VALUES 
(1, 1, 85),
(1, 3, 88),
(2, 2, 90),
(3, 1, 70),
(3, 4, 75),
(4, 2, 95);

SELECT * FROM students;
SELECT * FROM courses;

SELECT s.name AS Student_Name, c.course_name AS Course, e.marks
FROM enrollments e
JOIN students s ON e.student_id = s.student_id
JOIN courses c ON e.course_id = c.course_id;

UPDATE enrollments
SET marks = 92
WHERE student_id = 1 AND course_id = 1;

DELETE FROM students
WHERE name = 'Karim';

SELECT c.course_name, AVG(e.marks) AS avg_marks
FROM enrollments e
JOIN courses c ON e.course_id = c.course_id
GROUP BY c.course_name;

SELECT s.name, AVG(e.marks) AS average_score
FROM students s
JOIN enrollments e ON s.student_id = e.student_id
GROUP BY s.name
ORDER BY average_score DESC
LIMIT 1;
