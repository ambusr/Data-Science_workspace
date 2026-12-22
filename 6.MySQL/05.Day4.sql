#1. WHERE Clause

SELECT * FROM student_details
WHERE age > 20;

#4. LIMIT Clause

SELECT * FROM student_details
LIMIT 5;

#5. DISTINCT Clause

SELECT DISTINCT course
FROM student_details;

#6. ALIAS – Column Alias

SELECT student_name AS name, fees AS course_fees
FROM student_details;

#7. ALIAS – Table Alias

SELECT *
FROM student_details AS s;

#8. ORDER BY – Ascending Order

SELECT * FROM student_details
ORDER BY fees ASC;

#9. ORDER BY – Descending Order

SELECT * FROM student_details
ORDER BY fees DESC;

#15. WHERE with LIMIT

SELECT * FROM student_details
WHERE age > 20
LIMIT 5;

#16. DISTINCT with ORDER BY

SELECT DISTINCT course
FROM student_details
ORDER BY course ASC;

#17. WHERE with BETWEEN

SELECT * FROM student_details
WHERE age BETWEEN 20 AND 25;

#18. WHERE with LIKE

SELECT * FROM student_details
WHERE student_name LIKE 'A%';

#19. WHERE with IN

SELECT * FROM student_details
WHERE course IN ('Python', 'Java');

#20. WHERE with IS NULL

SELECT * FROM student_details
WHERE email IS NULL;









use student;
SELECT * FROM student_details
WHERE NOT course = 'Python';

SELECT * FROM student_details
WHERE age BETWEEN 22 AND 26;

select * from student_details where student_name like 'A%' or student_name like 'M%';
select * from student_details where student_name like 'A%' And student_name like '%n';

create table CopyStudent like student_details;
insert into Copystudent select * from student_details;
select * from Copystudent;
drop table copystudent;

select * from student_details order by rand() limit 1;

###########String functions############
#1. char length ()
select course,char_length(course) as length from student_details;

#2. concat()
select concat(student_id," ",student_name) as ID_Name from student_details;

#3. Format() (decimal)
select format(250500.5634,3) as new_number;

#4 insert ()
select insert("Google",1,3,"FFF");

#5 upper();
select upper('hello world') as NewString;

#6 lower()
select lower("HELLO") as New;

#7 reverse()
select reverse("Hello") as New_String;

# 8 length
select length("Python") as length;

# substring
select substring("Hello",1,4);

# left(), right()
select left("Hello",4);
select right("Hello", 3);

##excercise

-- student table - stu id, student name, age, place(pri key - st id)
-- couse  table - course id, course name(prim key-course id
-- enrolment table - enrol id, course id, student id(pkey-enrol id, foreign key - stu id, course id) (5 student details
