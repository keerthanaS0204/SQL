CREATE DATABASE Day2_Practice;
USE Day2_Practice;

CREATE TABLE Students (
    RollNo INT,
    Name VARCHAR(50),
    Age INT,
    Department VARCHAR(30),
    Marks INT
);

INSERT INTO Students VALUES
(101, 'Arun', 18, 'CSE', 85),
(102, 'Priya', 19, 'ECE', 92),
(103, 'Kavin', 18, 'IT', 76),
(104, 'Divya', 20, 'CSE', 88),
(105, 'Ravi', 19, 'ECE', 92);

SELECT * FROM Students;
select distinct Names from Students;
select * from Students;
select * from Students order by Age ASC;
select Name,marks from Students order by marks desc;
select * from Students limit 3;
select * from Students where Age>18;
select Department,Count(*) as TotalStudents
from Students
group by Department;
select Department,Count(*) as TotalStudents
from Students
group by Department
having count(*)>1;
select count(*)from Students;
select sum(marks)from Students;
select avg(marks)from Students;
select max(marks)from Students;
select min(marks)from Students;
select max(marks) as Highest_Mark, min(marks) as Lowest_Mark from Students;
CREATE TABLE Departments (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50)
);

CREATE TABLE StudentDetails (
    RollNo INT PRIMARY KEY,
    Name VARCHAR(50),
    DeptID INT,
    FOREIGN KEY (DeptID) REFERENCES Departments(DeptID)
);
insert into Departments (DeptID, DeptName) VALUES
(1, 'CSE'),
(2, 'IT'),
(3, 'ECE');

select * from Departments;
insert into StudentDetails (RollNo, Name, DeptID) values
(101, 'Reya', 1),
(102, 'Thanya', 2),
(103, 'Shamiksha',3);

select * from StudentDetails;
insert into StudentDetails (RollNo, Name, DeptID) values (101, 'Keerthana', 1);
insert into StudentDetails (RolNo,Name,DeptID) values (104,'keerthana',8);
select Department, AVG(marks) AS Average_Marks
from Students
group by Department
having avg(marks) > 80;
SELECT COUNT(DISTINCT Age) AS Unique_Ages
FROM Students;
SELECT Name, Department, marks
FROM Students
ORDER BY marks DESC
LIMIT 2;
SELECT Department, Age, COUNT(*) AS Student_Count
FROM Students
GROUP BY Department, Age;
SELECT Department, COUNT(*) AS Student_Count, SUM(marks) AS Total_Marks
FROM Students
GROUP BY Department
HAVING COUNT(*) >= 2 AND SUM(marks) > 170;
SELECT AVG(marks) AS Average_Marks
FROM Students
WHERE Department IN ('CSE', 'ECE');
SELECT Department, SUM(marks) AS Total_Marks
FROM Students
WHERE marks >= 85
GROUP BY Department;
SELECT Department, AVG(marks) AS Average_Marks
FROM Students
GROUP BY Department
ORDER BY Average_Marks DESC
LIMIT 1;
CREATE TABLE Courses (
   CourseID INT PRIMARY KEY,
   CourseName VARCHAR(50)
   );
INSERT INTO Courses (CourseID, CourseName) VALUES
(101, 'Database Management Systems'),
(102, 'Python Programming'),
(103, 'Data Structures');
SELECT * FROM Courses;
CREATE TABLE StudentCourses (
    EntryID INT PRIMARY KEY,
    RollNo INT,
    CourseID INT,
    FOREIGN KEY (RollNo) REFERENCES StudentDetails(RollNo),
    FOREIGN KEY (CourseID) REFERENCES Courses(CourseID)
);

INSERT INTO StudentCourses (EntryID, RollNo, CourseID) VALUES (1, 101, 101);
SELECT * FROM StudentCourses;
INSERT INTO StudentCourses (EntryID, RollNo, CourseID) VALUES (2, 101, 999);
select *
from Students
where Age = 18 and department = 'CSE';
select *
from Students 
where department='CSE' or 'ECE';
select * from Students where marks = 92;
select * from Students where Name like 'R%';
select * from Students where marks between 75 and 90;
select * from Students where department in ('CSE','ECE','IT');
select Name,marks,
   CASE
           WHEN Marks >= 40 THEN 'PASS'
           ELSE 'FAIL'
		end as result
        
  FROM Students;










    















