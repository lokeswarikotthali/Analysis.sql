-- Student Marks Analysis Project
-- Created by Lokeswari for Data Science 

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(50),
    subject VARCHAR(30),
    marks INT,
    city VARCHAR(30)
);

INSERT INTO students (name, subject, marks, city) VALUES
('Lokeswari', 'SQL', 85, 'Vizianagaram'),
('Ravi', 'Python', 78, 'Hyderabad'),
('Priya', 'SQL', 92, 'Vizag'),
('Arjun', 'Excel', 88, 'Vijayawada'),
('Sita', 'Python', 95, 'Vizianagaram'),
('Kiran', 'SQL', 73, 'Hyderabad');

-- 1. All students data
SELECT * FROM students;

-- 2. Students with marks > 80
SELECT name, subject, marks FROM students WHERE marks > 80;

-- 3. Highest marks student
SELECT name, subject, marks FROM students ORDER BY marks DESC LIMIT 1;

-- 4. Average marks by subject - GROUP BY use chesam
SELECT subject, AVG(marks) as average_marks FROM students GROUP BY subject;

-- 5. Count students from each city
SELECT city, COUNT(*) as total_students FROM students GROUP BY city;

-- 6. Students from Vizianagaram sorted by marks
SELECT name, marks FROM students WHERE city = 'Vizianagaram' ORDER BY marks DESC;
