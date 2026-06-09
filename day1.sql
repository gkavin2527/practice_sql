--Day 1 MySQL Practice--

--CREATE DATABASE AND TABLES--

CREATE DATABASE practice_db;

USE practice_db;

CREATE TABLE Students (
    ->     StudentID INT,
    ->     Name VARCHAR(50),
    ->     Gender VARCHAR(10),
    ->     Department VARCHAR(20),
    ->     City VARCHAR(20),
    ->     Marks INT
    -> );

  INSERT INTO Students VALUES
    -> (101,'Nitheesh','Male','CSE','Madurai',92),
    -> (102,'Kavin','Male','AIML','Chennai',85),
    -> (103,'Priya','Female','CSE','Coimbatore',78),
    -> (104,'Arun','Male','ECE','Madurai',65),
    -> (105,'Divya','Female','IT','Trichy',88),
    -> (106,'Rahul','Male','CSE','Madurai',45),
    -> (107,'Sneha','Female','AIML','Salem',95),
    -> (108,'Vijay','Male','IT','Chennai',72),
    -> (109,'Anu','Female','ECE','Madurai',81),
    -> (110,'Ramesh','Male','CSE','Trichy',55),
    -> (111,'Keerthi','Female','AIML','Madurai',91),
    -> (112,'Sathish','Male','IT','Coimbatore',60),
    -> (113,'Harini','Female','ECE','Salem',84),
    -> (114,'Ajay','Male','CSE','Chennai',76),
    -> (115,'Meena','Female','IT','Madurai',89);

--SELECT QUERIES--

SELECT * FROM Students;

SELECT Name, Marks FROM Students;

SELECT city FROM Students;

SELECT Name, Department, City FROM Students;

-- DISTINCT QUERIES--
SELECT DISTINCT Department FROM Students;

SELECT Distinct city FROM students;

Select distinct marks from students;

--WHERE CLAUSE QUERIES--

SELECT * from students where marks > (Select AVG(marks) from students);

SELECT * FROM Students where name LIKE '%a%';

select * from students where marks%5 = 0;

--ORDER BY QUERIES--

select * from students order by LENGTH(name) asc;

select * from students order by marks desc;

select * from students order by city asc;

--AND, OR, NOT QUERIES--

Select * from students where marks > 80 AND name LIKE '%a%';

select * from students where city = 'chennai' AND marks % 2 = 0;

select * from students where gender = 'female' AND marks < (select AVG(marks) from students where gender = 'female');

select * from students where (Select MAX(marks)from students) OR (Select MIN(marks) from students);

select * from students where name LIKE 'a%' OR Name LIKE '%n';

select * from students where city = 'chennai' OR marks >90;

select * from students where not marks > 80;

select * from students where NOT name like '%a%';

SELECT * FROM students WHERE city <> (SELECT city FROM (SELECT city FROM students GROUP BY city ORDER BY COUNT(*) DESC LIMIT 1) t);

-- INSERT, UPDATE, DELETE QUERIES--

Insert into students values(116,'Karthik','Male','CSE','Salem','100');

insert into students values(117,'Dhayal','Male','DS','Madurai','93'),
(118,'Anitha','Female','DS','Chennai','87'),
-(119,'Suresh','Male','DS','Coimbatore','79');

insert into students value(120,'Priyanka','Female','DS',NULL,'82');

insert into students value(121,'Bharani','Male',NULL,'Chennai','91');

update students set marks = marks + 5;

update students set city = 'Madurai' where city IS NULL;

update students set department = 'AIML' where marks = (select max_marks from (select max(marks) as max_marks from students) t);

delete from students where marks < 35;

delete from students where department IS NULL;

delete from students where marks = (Select min_marks FROM (SELECT MIN(marks) as min_marks from students) t);