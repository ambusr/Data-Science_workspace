-- Create a database named College.
create database college; 

-- Create a table named Students with the following columns:
-- Student_ID,Name,Age,Gender,Department,Marks

use college;
create table Students
 (Student_ID varchar(10) primary key,
Name varchar(30),
Age int,
Gender varchar(15),
Department varchar(25),
Marks int
);

-- 1.Display all tables in the database.alter
show tables;
-- 2.Display the structure of the Students table using DESC.
desc students;
-- 3.Add a new column named Email.
alter table students 
add Email varchar(50);
-- 4.Modify the data type of the Age column.
alter table students modify column age decimal(2);
-- 5.Rename the table Students to Student_Details.
alter table students rename Student_Details;
-- 6.Delete the Email column.
alter table student_details drop column email;
-- 7.Drop the Student_Details table.
drop table student_details;
-- 8.Insert 10 student records into the Students table.
insert into students (student_id,Name,age,gender,department,marks)
values (001,'Sumesh',22,'Male','Science',455),
(002,'Ramesh',23,'Male','Commerce',425),
(003, 'Anjali', 21, 'Female', 'Science', 468),
(004, 'Arun', 24, 'Male', 'Commerce', 390),
(005, 'Meera', 22, 'Female', 'Computer Science', 445),
(006, 'Rahul', 23, 'Male', 'Science', 410),
(007, 'Priya', 20, 'Female', 'Commerce', 480),
(008, 'Vishnu', 25, 'Male', 'Computer Science', 375),
(009, 'Sneha', 21, 'Female', 'Science', 435),
(010, 'Kiran', 22, 'Male', 'Commerce', 400);
-- 9.insert a single student record.
insert into students (student_id,Name,age,gender,department,marks)
values (011,'Smitha',25,'Female','Science',411);
select * from students;
-- 10.Insert multiple records using one INSERT statement.
#same as above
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