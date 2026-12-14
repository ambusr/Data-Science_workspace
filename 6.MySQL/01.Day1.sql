create database mydb;
create database test;
drop database test;
CREATE DATABASE IF NOT EXISTS student;
use student;
create table student_details (
    student_id INT PRIMARY KEY,
    student_name VARCHAR(50),
    age INT,
    gender VARCHAR(10),
    email VARCHAR(100),
    phone BIGINT,
    course VARCHAR(50),
    fees DECIMAL(10,2));
   drop table student_details1;
   
   
   # excercise 1
   
create database MyCompany;
use MyCompany;
create table Employee_details (
employee_id int primary key,
employee_name varchar(50),
age int,
phone_number bigint,
salary decimal(10,2),
gender varchar(10),
designation varchar(30),
email_id varchar(30)
);
