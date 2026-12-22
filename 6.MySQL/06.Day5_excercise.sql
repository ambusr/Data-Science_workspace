-- Create a database named College.
create database college; 

-- Create a table named Students with the following columns:
create table Students (
'Student_ID' varchar(10) primary key,
'Name' varchar(30),
'Age' int,
'Gender' varchar(15),
'Department' varchar(25),
'Marks' int
);
-- Student_ID
-- Name
-- Age
-- Gender
-- Department
-- Marks
-- 1.Display all tables in the database.
-- 2.Display the structure of the Students table using DESC.
-- 3.Add a new column named Email.
-- 4.Modify the data type of the Age column.
-- 5.Rename the table Students to Student_Details.
-- 6.Delete the Email column.
-- 7.Drop the Student_Details table.
-- 8.Insert 10 student records into the Students table.
-- 9.insert a single student record.
-- 10.Insert multiple records using one INSERT statement.
-- 11.Update the marks of a student whose Student_ID is 101.
-- 12.increase the marks of all students by 5.
-- 13.Update the department of a particular student.
-- 14.Delete a student whose Student_ID is 105.
-- 15.delete all students belonging to the ECE department.
-- 16.Display all student records.
-- 17.Display only Name and Marks.
-- 18.Find students who scored more than 80 marks.
-- 19.Find students whose age is between 18 and 22.
-- 20.Display students belonging to the Computer Science department.
-- 21.Find students whose gender is Female.
-- 22.Display students who scored less than 40 marks.
-- 23.Find students whose names start with 'A'.
-- 24.Find students whose names end with 'a'.
-- 25.Display students whose marks are between 60 and 90.