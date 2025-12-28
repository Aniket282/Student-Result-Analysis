
CREATE DATABASE studentresultdb;
USE studentresultdb;

--  Create Student Table
CREATE TABLE student (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    student_name VARCHAR(100) NOT NULL,
    department VARCHAR(50),
    year INT,
    email VARCHAR(100)
);
select * from student;
desc student;
--  Create Subject Table
CREATE TABLE subject (
    subject_id INT PRIMARY KEY AUTO_INCREMENT,
    subject_name VARCHAR(100) NOT NULL,
    max_marks INT DEFAULT 100
);
desc subject;
--  Create Marks Table
CREATE TABLE marks (
    mark_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    subject_id INT,
    marks_obtained INT,
    FOREIGN KEY (student_id) REFERENCES student(student_id) ON DELETE CASCADE,
    FOREIGN KEY (subject_id) REFERENCES subject(subject_id) ON DELETE CASCADE
);
desc marks;

--  Create Result Table (to store average and grade)
CREATE TABLE result (
    result_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    total_marks INT,
    percentage DECIMAL(5,2),
    grade CHAR(2),
    FOREIGN KEY (student_id) REFERENCES student(student_id) ON DELETE CASCADE
);
desc result;

--  Insert Sample Data into Student Table
INSERT INTO student (student_name, department, year, email) VALUES
('Amit Sharma', 'CSE', 3, 'amit@gmail.com'),
('Priya Mehta', 'Elec', 3, 'priya@gmail.com'),
('Ravi Kumar', 'ECE', 2, 'ravi@gmail.com'),
('Neha Patel', 'ME', 2, 'neha@gmail.com'),
('Vikas Singh', 'IT', 3, 'vikas@gmail.com'),
('Sneha Rao', 'CSE', 1, 'sneha@gmail.com');
select * from student;
update student 
set department='Elec'
where student_id=2;

select * from student 
where student_name like 'A%';

select * from student
--  Insert Subjects
INSERt INTO subject (subject_name) VALUES
('Mathematics'),
('Physics'),
('Chemistry'),
('Computer Science');
desc subject;
select * from subject;

-- Insert Marks
INSERT INTO marks (student_id, subject_id, marks_obtained) VALUES
(1, 1, 85), (1, 2, 78), (1, 3, 90), (1, 4, 88),
(2, 1, 72), (2, 2, 68), (2, 3, 80), (2, 4, 74),
(3, 1, 90), (3, 2, 95), (3, 3, 88), (3, 4, 92),
(4, 1, 80), (4, 2, 92), (4, 3, 83), (4, 4, 91),
(5, 1, 95), (5, 2, 95), (5, 3, 88), (5, 4, 72),
(6, 1, 98), (6, 2, 96), (6, 3, 84), (6, 4, 93);
select * from marks;

--  Generate Results (Total, Percentage, Grade)
INSERT INTO result (student_id, total_marks, percentage, grade)
SELECT 
    s.student_id,
    SUM(m.marks_obtained) AS total_marks,
    ROUND(AVG(m.marks_obtained), 2) AS percentage,
    CASE 
        WHEN AVG(m.marks_obtained) >= 90 THEN 'A+'
        WHEN AVG(m.marks_obtained) >= 80 THEN 'A'
        WHEN AVG(m.marks_obtained) >= 70 THEN 'B'
        WHEN AVG(m.marks_obtained) >= 60 THEN 'C'
        ELSE 'F'
    END AS grade
FROM student s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id;
select * from result;

--  View All Results
SELECT s.student_name, s.department, r.total_marks, r.percentage, r.grade
FROM result r
JOIN student s ON r.student_id = s.student_id;


SELECT 
    s.student_id,
    s.student_name,
    SUM(m.marks_obtained) AS total_marks
FROM student s
JOIN marks m ON s.student_id = m.student_id
GROUP BY s.student_id, s.student_name
ORDER BY total_marks DESC
LIMIT 5;
