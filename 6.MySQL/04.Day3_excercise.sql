create database company;
use company;
			# Create TABLE worker
create table worker 
(Worker_Id  int PRIMARY KEY,
FIRST_NAME varchar(50),
LAST_NAME varchar(50),
SALARY decimal(10,2),
JOINING_DATE datetime,
DEPARTMENT varchar(30));

insert into Worker (Worker_Id,FIRST_NAME,LAST_NAME,SALARY,JOINING_DATE,DEPARTMENT) 
values 
('1', 'Monika', 'Arora', 100000, '2014-02-20 09:00:00', 'HR'),
('2', 'Niharika', 'Verma', 80000, '2014-06-11 09:00:00', 'Admin'),
('3', 'Vishal', 'Singhal', 300000, '2014-02-20 09:00:00', 'HR'),
('4', 'Amitabh', 'Singh', 500000, '2014-02-20 09:00:00', 'Admin'),
('5', 'Vivek', 'Bhati', 500000, '2014-06-11 09:00:00', 'Admin'),
('6', 'Vipul', 'Diwan', 200000, '2014-06-11 09:00:00', 'Account'),
('7', 'Satish', 'Kumar', 75000, '2014-01-20 09:00:00', 'Account'),
('8', 'Geetika', 'Chauhan', 90000, '2014-04-11 09:00:00', 'Admin');
select * from worker;
				# Create TABLE Bonus
create table Bonus
(WORKER_REF_ID int  ,
 BONUS_DATE datetime,
 BONUS_AMOUNT int,
 FOREIGN KEY (Worker_Ref_id) REFERENCES worker(Worker_Id));
insert into Bonus
(WORKER_REF_ID, BONUS_DATE, BONUS_AMOUNT)
values
(1, '2016-02-20 00:00:00', 5000),
(2, '2016-06-11 00:00:00', 3000),
(3, '2016-02-20 00:00:00', 4000),
(1, '2016-02-20 00:00:00', 4500),
(2, '2016-06-11 00:00:00', 3500);

				# Create TABLE Title
create table Title (
WORKER_REF_ID int,
WORKER_TITLE varchar(30),
AFFECTED_FROM datetime,
FOREIGN KEY (WORKER_REF_ID) REFERENCES worker(Worker_Id)
);
INSERT INTO Title
(WORKER_REF_ID, WORKER_TITLE, AFFECTED_FROM)
VALUES
(1, 'Manager', '2016-02-20 00:00:00'),
(2, 'Executive', '2016-06-11 00:00:00'),
(8, 'Executive', '2016-06-11 00:00:00'),
(5, 'Manager', '2016-06-11 00:00:00'),
(4, 'Asst. Manager', '2016-06-11 00:00:00'),
(7, 'Executive', '2016-06-11 00:00:00'),
(6, 'Lead', '2016-06-11 00:00:00'),
(3, 'Lead', '2016-06-11 00:00:00');
select * from Bonus;
select * from Title;

#Q-1. Write an SQL query to fetch “FIRST_NAME” from Worker table using the alias name as <WORKER_NAME>.
select FIRST_NAME as WORKER_NAME from worker;

-- Q-2. Write an SQL query to fetch “FIRST_NAME” from Worker table in upper case.
select upper(FIRST_NAME) as FIRST_NAME from worker;

-- Q-3. Write an SQL query to fetch unique values of DEPARTMENT from Worker table.
select distinct DEPARTMENT from worker;

-- Q-4. Write an SQL query to print the first three characters of  FIRST_NAME from Worker table.
SELECT LEFT(FIRST_NAME, 3) as FIRST_NAME FROM Worker;
SELECT SUBSTRING(FIRST_NAME, 1, 3) as FIRST_NAME FROM Worker;

-- Q-5. Write an SQL query to find the position of the alphabet (‘a’) in the first name column ‘Amitabh’ from Worker table.
SELECT INSTR(FIRST_NAME, 'a') FROM Worker WHERE FIRST_NAME = 'Amitabh';

-- Q-6. Write an SQL query to print the FIRST_NAME from Worker table after removing white spaces from the right side.
SELECT RTRIM(FIRST_NAME)as First_Name FROM Worker;

-- Q-7. Write an SQL query to print the DEPARTMENT from Worker table after removing white spaces from the left side.
SELECT RTRIM(DEPARTMENT)as DEP FROM Worker;

-- Q-8. Write an SQL query that fetches the unique values of DEPARTMENT from Worker table and prints its length.
SELECT DISTINCT DEPARTMENT as DEP, LENGTH(DEPARTMENT) AS DEPT_LENGTH FROM Worker;

-- Q-9. Write an SQL query to print the FIRST_NAME from Worker table after replacing ‘a’ with ‘A’.
SELECT REPLACE(FIRST_NAME, 'a', 'A') AS FIRST_NAME FROM Worker;

-- Q-10. Write an SQL query to print the FIRST_NAME and LAST_NAME from Worker table into a single column COMPLETE_NAME. A space char should separate them.
SELECT CONCAT(FIRST_NAME, ' ', LAST_NAME) AS COMPLETE_NAME FROM Worker;
-- Q-13. Write an SQL query to print details for Workers with the first name as “Vipul” and “Satish” from Worker table.
use mycompany;
select * from worker where First_Name in ('Vipul','Satish');
-- Q-14. Write an SQL query to print details of workers excluding first names, “Vipul” and “Satish” from Worker table.
select * from worker where First_Name not in ('Vipul','Satish');
-- Q-15. Write an SQL query to print details of Workers with DEPARTMENT name as “Admin”.
select * from worker where department = 'Admin';
-- Q-16. Write an SQL query to print details of the Workers whose FIRST_NAME contains ‘a’.
select * from worker where First_Name like '%a%';
-- Q-17. Write an SQL query to print details of the Workers whose FIRST_NAME ends with ‘a’.
select * from worker where First_Name like '%a';
-- Q-18. Write an SQL query to print details of the Workers whose FIRST_NAME ends with ‘h’ and contains six alphabets
select * from worker where First_Name like '%h' and length(First_Name)=6;
-- Q-19. Write an SQL query to print details of the Workers whose SALARY lies between 100000 and 500000.
Select * from worker where Salary between 100000 and 500000;
-- Q-20. Write an SQL query to print details of the Workers who have joined in Feb’2014.
select * from worker where year(Joining_Date)=2014 and month(Joining_date)=2;

-- Q-21. Write an SQL query to fetch the count of employees working in the department ‘Admin’.
select count(*) from worker as Employee_Count where department="Admin" ;
-- Q-22. Write an SQL query to fetch worker names with salaries >= 50000 and <= 100000.
select * from worker as Based_On_Salary where SALARY between 50000 and 100000;
-- Q-23. Write an SQL query to fetch the no. of workers for each department in the descending order.
select department, count(worker_id) as Total_Workers from worker 
group by department order by Total_Workers desc;
-- Q-24. Write an SQL query to print details of the Workers who are also Managers.
select * from worker inner join title on worker.worker_id=title.worker_ref_id where title.worker_title="Manager";
-- Q-25. Write an SQL query to fetch duplicate records having matching data in some fields of a table.
select salary,count(*) as duplicate_count from worker group by salary having duplicate_count>1;
#        or
SELECT *FROM worker
WHERE SALARY IN (
    SELECT SALARY FROM worker GROUP BY SALARY HAVING COUNT(*) > 1);
-- Q-26. Write an SQL query to show only odd rows from a table.
select * from worker where worker_id%2=1;
-- Q-27. Write an SQL query to show only even rows from a table.
select * from worker where worker_id%2=0;
-- Q-28. Write an SQL query to clone a new table from another table.
create table CopyStudent like student_details;
insert into Copystudent select * from student_details;
select * from Copystudent;
drop table copystudent;
-- Q-29. Write an SQL query to fetch intersecting records of two tables.
select* from worker w inner join bonus b on w.worker_id=b.worker_ref_id inner join title t on w.worker_id=t.worker_ref_id;
-- Q-30. Write an SQL query to show records from one table that another table does not have.
select * from worker w left join bonus b on w.worker_id=b.worker_ref_id where b.worker_ref_id is null;
-- Q-31. Write an SQL query to show the current date and time.
SELECT NOW();
-- Q-32. Write an SQL query to show the top n (say 10) records of a table.
select * from student_details limit  10;
-- Q-33. Write an SQL query to determine the nth (say n=5) highest salary from a table.
select * from worker order by salary desc limit 5;

-- Q-34. Write an SQL query to determine the 5th highest salary without using TOP or limit method.

-- Q-35. Write an SQL query to fetch the list of employees with the same salary.

-- Q-36. Write an SQL query to show the second highest salary from a table.

-- Q-37. Write an SQL query to show one row twice in results from a table

-- Q-38. Write an SQL query to fetch intersecting records of two tables.

-- Q-39. Write an SQL query to fetch the first 50% records from a table.

-- Q-40. Write an SQL query to fetch the departments that have less than five people in it.

-- Q-41. Write an SQL query to show all departments along with the number of people in there.

-- Q-42. Write an SQL query to show the last record from a table.

-- Q-43. Write an SQL query to fetch the first row of a table.

-- Q-44. Write an SQL query to fetch the last five records from a table.

-- Q-45. Write an SQL query to print the name of employees having the highest salary in each department.

-- Q-46. Write an SQL query to fetch three max salaries from a table.

-- Q-47. Write an SQL query to fetch three min salaries from a table.

-- Q-48. Write an SQL query to fetch nth max salaries from a table.

-- Q-49. Write an SQL query to fetch departments along with the total salaries paid for each of them.

-- Q-50. Write an SQL query to fetch the names of workers who earn the highest salary.




