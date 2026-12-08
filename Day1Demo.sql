show databases;
drop database if exists test;
CREATE database if not exists class; 
use class;

CREATE TABLE Cust1 (
    CustID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    Country VARCHAR(50)
);

-- Inserting the data into the table
INSERT INTO Cust1 (CustID, FirstName, Country) VALUES
(1, 'Alice', 'USA'),
(2, 'Bob', 'UK'),
(3, 'Charlie','Canada');

select * from Cust1;

create table emp(
	Emp_ID int primary key,
    F_name varchar(50),
    L_name varchar(50),
    Positions varchar(100),
    Salary Decimal(10,2),
    HireDate Date,
    Dep_ID int,
    Man_ID int,
    Country varchar(50)
);

INSERT into emp
(Emp_ID,F_name,L_name,Positions,Salary,HireDate,Dep_ID,Man_ID,Country)
values
(101, 'Alice', 'Smith', 'Director', 95000.00, '2020-03-15', 1, null, 'USA'),
(102, 'Bob', 'Jones', 'Software Engineer', 75000.00, '2021-06-01', 1, 101, 'USA'),
(103, 'Charlie', 'Brown', 'HR Manager', 68000.00, '2019-11-20', 2, null, 'Canada'),
(104, 'Diana', 'Prince', 'Sales Executives', 62000.00, '2022-01-10', 3, null, 'USA'),
(105, 'Evan', 'Wright', 'Software Engineer', 72000.00, '2023-02-14', 1, 101, 'UK');
select * from emp;