create table Students(
RollNo INT,Name VARCHAR(50),
Age INT, Department VARCHAR(30), Mark int
);
insert INTO Students VALUES
(101,'reya',18,'AD',85),
(102,'thanya',19,'CSE',92),
(103,'shamiksha',17,'CSE',95),
(104,'keerthana',18,'AD',88);
SET SQL_SAFE_UPDATES = 0;
update Students
set Age = 19
where RollNo=101;
select * from Students;
select @@sql_safe_updates;




