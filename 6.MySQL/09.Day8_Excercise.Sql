-- 1.Excercise 1 
-- country table, capital table
-- country table- country_code,country_name
-- capital table  - capital_id,country_code,capital_name

-- do  - inner join, left,right
use join_demo;
CREATE TABLE country (
    country_code varchar(2) PRIMARY KEY,
    country_name VARCHAR(50));
CREATE TABLE capital (
    capital_id INT PRIMARY KEY,
    country_code varchar(2),
    capital_name VARCHAR(50),
    FOREIGN KEY (country_code) REFERENCES country(country_code));
INSERT INTO country VALUES
('IN', 'India'),
('US', 'USA'),
('UK', 'United Kingdom'),
('FR', 'France'),
('JP', 'Japan'),
('AU', 'Australia');

INSERT INTO capital VALUES
(101, 'IN', 'New Delhi'),
(102, 'US', 'Washington'),
(103, 'UK', 'London'),
(104, 'FR', 'Paris'),
(105, 'JP', 'Tokyo');

-- Inner join
select * from country inner join capital on country.country_code = capital.country_code;

-- LEFT JOIN
select * from country left join capital on country.country_code=capital.country_code;

-- Right join
select * from country right join capital on country.country_code=capital.country_code;





-- 2. old excercise 
-- student - stu_id(PK)( s1,s2,s3 etc),stu_nmae
-- course ta - courseid(PK)(c1,c2,c3 etc) course_name
-- enrol tab - enrol id(PK)(e1,e2,e3 etc), student id(FK)( s1,s2,s3 etc), course id(FK)(c1,c2,c3 etc)