# Create Database
Create database stud;
use stud;

#Create Table
create table student_details (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone BIGINT,
    course VARCHAR(50),
    fees DECIMAL(10,2));
    
# Verifying the table structure
 DESC  student_details

#Adding a new column or multiple columns
Alter table student_details
add dob date, add admission_dt date;

#Modifying a column datatype or size
ALTER TABLE student_details
MODIFY COLUMN student_name VARCHAR(100);

#Dropping a particular column
ALTER TABLE student_details
DROP COLUMN gender;
#adding back the droped one
Alter table student_details
add gender varchar(20);

#Renaming a particular column
ALTER TABLE student_details
RENAME COLUMN phone TO mobile_number;

#Renaming a table
RENAME TABLE student_details TO student_info;



#Deleting all records from a table (TRUNCATE)
TRUNCATE TABLE student_info;

# Deleting a table if it exists
DROP TABLE IF EXISTS student_info;

#Deleting an entire table
DROP TABLE student_info;

#############################################

# Displaying all student records
SELECT * FROM student_info;

#Selecting particular columns
SELECT student_id, student_name, age
FROM student_info;

#Selecting records using WHERE condition +(AND, OR NOT)
SELECT * FROM student_info
WHERE age > 20;

SELECT * FROM student_details
WHERE age > 20 AND fees > 10000;

SELECT * FROM student_info
WHERE course = 'Python' OR course = 'Data Science';

SELECT * FROM student_info
WHERE NOT course = 'Python';


#Selecting records using BETWEEN operator
SELECT * FROM student_info
WHERE age BETWEEN 20 AND 23;

#Selecting records using IN operator
SELECT * FROM student_info
WHERE course IN ('Python', 'Java');

#Selecting records using LIKE operator
SELECT * FROM student_info
WHERE student_name LIKE 'A%'; #(shows student names starting with 'A')

#Selecting distinct course names(Shows only single instant of values)
SELECT DISTINCT course
FROM student_info;

#Sorting records in ascending order
SELECT * FROM student_info
ORDER BY fees ASC;

#Sorting records in descending order
SELECT * FROM student_info
ORDER BY fees DESC;

#Limiting the number of records
SELECT * FROM student_info
LIMIT 2;
	# with offset
SELECT * FROM student_info
LIMIT 4 OFFSET 2;

#Selecting records using IS NULL
SELECT * FROM student_info
WHERE email IS NULL;

#Selecting records using IS NOT NULL
SELECT * FROM student_info
WHERE email IS NOT NULL;



