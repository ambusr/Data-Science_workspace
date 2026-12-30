use datascience;
#1. COUNT() – Counts the total number of students

SELECT COUNT(*)
FROM student_details;

#2. COUNT() – Counts non-NULL email values

SELECT COUNT(email)
FROM student_details;

#3. SUM() – Calculates the total course fees

SELECT SUM(fees)
FROM student_details;

#4. AVG() – Calculates the average course fees

SELECT AVG(fees)
FROM student_details;

#5. MIN() – Finds the minimum course fees

SELECT MIN(fees)
FROM student_details;

#6. MAX() – Finds the maximum course fees

SELECT MAX(fees)
FROM student_details;

#7. COUNT() with GROUP BY

SELECT course, COUNT(*)
FROM student_details
GROUP BY course;

#8. SUM() with GROUP BY

SELECT course, SUM(fees)
FROM student_details
GROUP BY course;

#9. AVG() with GROUP BY

SELECT course, AVG(fees)
FROM student_details
GROUP BY course;

#10. MIN() with GROUP BY

SELECT course, MIN(fees)
FROM student_details
GROUP BY course;

#11. MAX() with GROUP BY

SELECT course, MAX(fees)
FROM student_details
GROUP BY course;

#12. Aggregate functions with HAVING

SELECT course, COUNT(*) as count FROM student_details GROUP BY course HAVING COUNT(*) > 2;

#13. Multiple aggregate functions in one query

SELECT
COUNT(*) AS total_students,
SUM(fees) AS total_fees,
AVG(fees) AS average_fees,
MIN(fees) AS minimum_fees,
MAX(fees) AS maximum_fees
FROM student_details;

#14. Aggregate functions with WHERE

SELECT AVG(fees)
FROM student_details
WHERE course = 'Python';




-- GROUP BY and HAVING in SQL
-- Both GROUP BY and HAVING are used to group records and filter grouped data in SQL.
-- 1. GROUP BY in SQL
-- Definition: GROUP BY is used to group rows that have the same values in a particular column.
-- It is commonly used with aggregate functions such as:
-- COUNT()
-- SUM()
-- AVG()
-- MAX()
-- MIN()
-- Syntax
-- SELECT column_name, aggregate_function(column_name)
-- FROM table_name
-- GROUP BY column_name;
-- Example
-- Consider an Employee table:
-- Emp_ID Name Department Salary
-- 1 		Arun 	IT 		30000
-- 2 		Anu 	HR 		25000
-- 3 		Rahul 	IT  	40000
-- 4 		Meera 	HR 		35000
-- 5 		Amal 	Sales 	20000
-- Question 1: Find the total salary of each department.
SELECT Department, SUM(Salary)
FROM Employee
GROUP BY Department;
-- Output:
-- Department  SUM(Salary)
-- IT			 70000
-- HR			 60000
-- Sales 		20000
-- Question 2: Count the number of employees in each department.
-- SELECT Department, COUNT(*) FROM Employee GROUP BY Department;

-- Question 3: Find the average salary of each department.
-- SELECT Department, AVG(Salary) FROM Employee GROUP BY Department;

-- 2. HAVING in SQL
-- Definition: HAVING is used to filter grouped records based on a condition.
-- It is generally used with GROUP BY.
-- Syntax
-- SELECT column_name, aggregate_function(column_name) FROM table_name GROUP BY column_name HAVING condition;
-- Examples
-- Question 1: Display departments where the total salary is greater than 30,000.
-- SELECT Department, SUM(Salary) FROM Employee GROUP BY Department HAVING SUM(Salary) > 30000;
-- Output:
-- Department 	 SUM(Salary)
-- IT				70000
-- HR				60000
-- Question 2: Display departments having more than 1 employee.
-- SELECT Department, COUNT(*)
-- FROM Employee
-- GROUP BY Department
-- HAVING COUNT(*) > 1;
-- Question 3: Display departments where the average salary is greater than 30,000.
-- SELECT Department, AVG(Salary)
-- FROM Employee
-- GROUP BY Department
-- HAVING AVG(Salary) > 30000;

#21. Using WHERE with GROUP BY

SELECT course, COUNT(*)
FROM student_details
WHERE fees > 10000
GROUP BY course;

#22. Using GROUP BY with HAVING and ORDER BY

SELECT course, COUNT(*)
FROM student_details
GROUP BY course
HAVING COUNT(*) > 1
ORDER BY course ASC;

#16. Grouping students by course

SELECT course, COUNT(*)
FROM student_details
GROUP BY course;

#17. Grouping students by age

SELECT age, COUNT(*)
FROM student_details
GROUP BY age;

#18. Filtering grouped records using HAVING

SELECT course, COUNT(*)
FROM student_details
GROUP BY course
HAVING COUNT(*) > 2;