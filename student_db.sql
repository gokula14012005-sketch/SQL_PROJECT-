-- Create Table
CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    department VARCHAR(50),
    marks INT
);

-- Insert Data
INSERT INTO students (name, age, gender, department, marks) VALUES
('Arun', 20, 'Male', 'CSE', 85),
('Priya', 21, 'Female', 'IT', 90),
('Karthik', 19, 'Male', 'ECE', 78),
('Sneha', 20, 'Female', 'CSE', 88);

-- View All Students
SELECT * FROM students;




-- Students with marks above 80
SELECT * FROM students
WHERE marks > 80;

-- Sort students by marks (High to Low)
SELECT * FROM students
ORDER BY marks DESC;

-- Update marks
UPDATE students
SET marks = 95
WHERE name = 'Priya';

-- Delete a student
DELETE FROM students
WHERE name = 'Karthik';

-- Aggregate Functions
-- Average marks
SELECT AVG(marks) AS average_marks FROM students;

-- Highest marks
SELECT MAX(marks) AS highest_marks FROM students;

-- Count total students
SELECT COUNT(*) AS total_students FROM students;

-- Department wise average
SELECT department, AVG(marks) AS dept_avg
FROM students
GROUP BY department;