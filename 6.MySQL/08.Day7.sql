CREATE DATABASE join_demo;
USE join_demo;
#3. Create department table

CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50),
    location VARCHAR(50));
    
#4. Create student_details table

CREATE TABLE student_details (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    course VARCHAR(50),
    fees DECIMAL(10,2),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

#5. Insert records into department

INSERT INTO department VALUES
(1, 'Python', 'Kochi'),
(2, 'Data Science', 'Trivandrum'),
(3, 'Java', 'Kollam'),
(4, 'Web Development', 'Calicut'),
(5, 'AI and ML', 'Thrissur');

#6. Insert records into student_details

INSERT INTO student_details VALUES
(101, 'Anu', 21, 'Python', 15000, 1),
(102, 'Rahul', 23, 'Data Science', 25000, 2),
(103, 'Meera', 22, 'Python', 15000, 1),
(104, 'Arjun', 24, 'Java', 12000, 3),
(105, 'Diya', 20, 'Data Science', 25000, 2),
(106, 'Kiran', 25, 'Web Development', 18000, 4),
(107, 'Sneha', 22, 'Python', 15000, 1),
(108, 'Vishnu', 23, 'Java', 12000, 3);

SELECT * FROM department;
SELECT * FROM student_details;
	
SELECT *
FROM student_details
INNER JOIN department
ON student_details.dept_id = department.dept_id;


#3. INNER JOIN using aliases

SELECT
s.student_name,
d.dept_name,
d.location
FROM student_details AS s
INNER JOIN department AS d
ON s.dept_id = d.dept_id;

#4. INNER JOIN with WHERE

SELECT s.student_name, d.dept_name
FROM student_details s
INNER JOIN department d
ON s.dept_id = d.dept_id
WHERE d.dept_name = 'Python';




#1. RIGHT JOIN

SELECT *
FROM student_details
RIGHT JOIN department
ON student_details.dept_id = department.dept_id;


SELECT *
FROM student_details
LEFT JOIN department
ON student_details.dept_id = department.dept_id;



