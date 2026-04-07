
-- question 
use worker;
create table worker(
worker_id int primary key,
first_name varchar(50),
last_name varchar(50),
salary int,
joining_date datetime,
department varchar(20)
);
 
INSERT INTO Worker 
    (WORKER_ID, FIRST_NAME, LAST_NAME, SALARY, JOINING_DATE, DEPARTMENT) VALUES
(1, 'Monika', 'Arora', 100000, '2014-02-20 09:00:00', 'HR'),
(2, 'Nihanka', 'Verma', 80000, '2014-06-11 09:00:00', 'Admin'),
(3, 'Vishal', 'Singhal', 300000, '2014-02-20 09:00:00', 'HR'),
(4, 'Amitabh', 'Singh', 500000, '2014-02-20 09:00:00', 'Admin'),
(5, 'Vivek', 'Bhati', 500000, '2014-06-11 09:00:00', 'Admin'),
(6, 'Vipul', 'Diwan', 200000, '2014-06-11 09:00:00', 'Account'),
(7, 'Satish', 'Kumar', 75000, '2014-01-20 09:00:00', 'Account'),
(8, 'Geetika', 'Chauhan', 90000, '2014-04-11 09:00:00', 'Admin');
 
 SELECT*FROM worker;
 
 use worker;
SELECT * FROM Worker ORDER BY FIRST_NAME ASC, DEPARTMENT DESC;
SELECT * FROM Worker WHERE FIRST_NAME IN ('Vipul', 'Satish');
SELECT * FROM Worker WHERE FIRST_NAME LIKE '_____h';
SELECT * FROM Worker WHERE SALARY BETWEEN 50000 AND 80000;
SELECT FIRST_NAME, LAST_NAME, COUNT(*) FROM Worker GROUP BY FIRST_NAME, LAST_NAME HAVING COUNT(*) > 1;
SELECT * FROM Worker LIMIT 6;
SELECT DEPARTMENT, COUNT(*) as NumOfWorkers FROM Worker GROUP BY DEPARTMENT HAVING COUNT(*) < 5;
SELECT DEPARTMENT, COUNT(*) as NumOfWorkers FROM Worker GROUP BY DEPARTMENT;
SELECT W.FIRST_NAME, W.DEPARTMENT, W.SALARY FROM Worker W INNER JOIN (SELECT DEPARTMENT, MAX(SALARY) AS MaxSalary FROM Worker GROUP BY DEPARTMENT
) AS D ON W.DEPARTMENT = D.DEPARTMENT AND W.SALARY = D.MaxSalary;
--  question 2
create database school;
CREATE TABLE Students (
    StdID INT PRIMARY KEY,
    StdName VARCHAR(100),
    Sex VARCHAR(10),
    Percentage INT,
    Class INT,
    Sec CHAR(1),
    Stream VARCHAR(20),
    DOB DATE
);

INSERT INTO Students (StdID, StdName, Sex, Percentage, Class, Sec, Stream, DOB)
VALUES 
(1001, 'Surekha Joshi', 'Female', 82, 12, 'A', 'Science', '1998-03-08'),
(1002, 'MAAHI AGARWAL', 'Female', 56, 11, 'C', 'Commerce', '2008-11-23'),
(1003, 'Sanam Verma', 'Male', 59, 11, 'C', 'Commerce', '2006-06-29'),
(1004, 'Ronit Kumar', 'Male', 63, 11, 'C', 'Commerce', '1999-11-05'),
(1005, 'Dipesh Pulkit', 'Male', 78, 11, 'B', 'Science', '2000-09-14'),
(1006, 'JAHANVI Puri', 'Female', 60, 11, 'B', 'Commerce', '2000-11-07'),
(1007, 'Sanam Kumar', 'Male', 23, 12, 'F', 'Commerce', '1999-03-08'),
(1008, 'SAHIL SARAS', 'Male', 56, 11, 'C', 'Commerce', '2000-11-07'),
(1009, 'AKSHRA AGARWAL', 'Female', 72, 12, 'B', 'Commerce', '1999-01-10'),
(1010, 'STUTI MISHRA', 'Female', 39, 11, 'F', 'Science', '2008-11-23');


use school;
select * from students;
select dob,stdname from students;
select*from students where percentage>=80;
select stdname,stream,percentage from students where percentage>80;
select*from students where stream="science" and percentage>75;