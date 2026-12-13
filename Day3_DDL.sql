-- MYSQL is not case-sensetive
use class;

-- Change dept name
alter table dept 
rename to Department;
alter table department
rename to Dept;

-- Remove table values
start transaction;
truncate table dept;
rollback;
drop table cust1;
rollback;
select * from dept;

-- rollback works on delete in mysql in without safe mode
delete from dept;
rollback;
]

INSERT INTO dept (Dep_ID, Dep_Name) 
VALUES
(1, 'Engineering'), 
(2, 'Human Resources'), 
(3, 'Sales'), 
(4, 'Marketing');
select * from dept;

select * from cust1;

-- Add/Delete Columns
alter table cust1
add email varchar(100);
alter table cust1
drop column email;

alter table cust1
add Email varchar(100),
add Bonus decimal(10,2);
alter table cust1
drop column Email,
drop column Bonus;

-- Modify/Rename/Change Column
alter table cust1
modify Country varchar(25),
rename column FirstName to Name;
alter table cust1
change column Country Country_Name varchar(100);

-- Task
CREATE TABLE Departments (
    Dep_ID INT PRIMARY KEY,
    Dep_Name VARCHAR(100),
    Location VARCHAR(100)
);

INSERT INTO Departments VALUES
(1,'IT','USA'),
(2,'Sales','USA'),
(3,'Marketing','India'),
(4,'Finance','UK'),
(5,'HR','India'),
(6,'Research','Germany');

-- rename table to my_Dept
alter table departments
rename to my_Dept;

-- rename table to Departments
alter table my_Dept
rename to departments;

-- rename the dept_name to my_dept
alter table departments
rename column Dep_Name to my_dept;

-- modify datatype of dep_Name to varchar(200)
alter table departments
modify my_dept varchar(200);

-- remove all the values for the talbe
truncate table departments;

-- delete the table
drop table departments;