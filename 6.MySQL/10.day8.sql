-- self join

use join_demo;
create table self_join ( 
emp_id int,
emp_name varchar(50),
manager_id int);
insert into self_join  values (1,'anu',null),(2,'manu',1),(3,'Rahul',1),(4,'priya',2),(5,'Arun',2);
select * from self_join;
select E.emp_name as Employee, 
M.Emp_Name as manager
from self_join E inner join self_join M on E.manager_ID=M.Emp_ID;

SELECT s1.student_id as S_id_1, s2.student_id as S_id_2,
s1.student_name AS Student1,
s2.student_name AS Student2,
s1.dept_id
FROM student_details s1
INNER JOIN student_details s2
ON s1.dept_id = s2.dept_id
WHERE s1.student_id <> s2.student_id;


SELECT
s1.student_id as Student_ID_1,
s2.student_id as Student_ID_2,
s1.student_name,
s2.student_name,
s1.course
FROM student_details s1
JOIN student_details s2
ON s1.dept_id = s2.dept_id
WHERE s1.student_id < s2.student_id;