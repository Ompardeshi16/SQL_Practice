select * from cust1;

-- Insert
insert into cust1
values
(4,'Rajesh','india');

insert into cust1
(CustID,Name,Country_Name)
values
(5,'Mahesh','bangladesh'),
(6,'Atif','Iran');

-- Update
update cust1
set Name = "Alice Dsouza"
where CustID = 1;

update cust1
set Name = "Rajesh Patil", Country_Name = "USA"
where CustID = 4;
select * from cust1;

INSERT INTO dept (Dep_ID, Dep_Name) 
VALUES (5, 'Finance');


CREATE TABLE Employees (
    Emp_ID INT PRIMARY KEY,
    FirstName VARCHAR(50),
    LastName VARCHAR(50),
    Position VARCHAR(100),
    Salary DECIMAL(10,2),
    HireDate DATE,
    Dep_ID INT,
    ManagerID INT NULL,
    Country VARCHAR(50),

    FOREIGN KEY (Dep_ID) REFERENCES dept(Dep_ID)
);


INSERT INTO Employees VALUES
(101,'John','Smith','Manager',90000,'2020-01-15',1,NULL,'USA'),
(102,'Jane','Doe','Developer',70000,'2021-05-10',1,101,'USA'),
(103,'James','Brown','Developer',70000,'2022-03-12',1,101,'USA'),
(104,'Jennifer','Taylor','Intern',35000,'2024-01-10',1,102,'USA'),

(105,'Michael','Johnson','Manager',85000,'2019-08-01',2,NULL,'USA'),
(106,'Robert','Wilson','Sales Executive',60000,'2021-07-15',2,105,'USA'),
(107,'Linda','Davis','Sales Executive',60000,'2022-02-10',2,105,'USA'),
(108,'David','Miller','Sales Executive',55000,'2023-04-20',2,105,'USA'),

(109,'Sarah','Anderson','Manager',88000,'2020-09-05',3,NULL,'India'),
(110,'Karen','Thomas','Marketing Specialist',50000,'2021-11-15',3,109,'India'),
(111,'Chris','Moore','Marketing Specialist',52000,'2022-08-12',3,109,'India'),
(112,'Jessica','Martin','Intern',30000,'2024-02-01',3,110,'India'),

(113,'William','Clark','Manager',95000,'2018-06-01',4,NULL,'UK'),
(114,'Patricia','Lewis','Accountant',65000,'2020-03-11',4,113,'UK'),
(115,'Daniel','Walker','Accountant',65000,'2021-04-01',4,113,'UK'),

(116,'Emma','Hall','Manager',80000,'2019-12-15',5,NULL,'India'),
(117,'Joseph','Allen','HR Executive',50000,'2021-09-22',5,116,'India'),
(118,'Jack','White','HR Executive',50000,'2022-01-18',5,116,'India');

select * from Employees;

-- Increase the salary of EmpID from 103 to 106
update Employees
set Salary = Salary + 5000
where Emp_ID between 103 and 106;

-- Change the country of David Miller to UK
update Employees
set Country = "UK"
where Emp_ID = 108;

-- Increase the salary by 10% for employees with a salary less than 50,000
set sql_safe_updates = 0;
update Employees
Set Salary = Salary * 1.10
where Salary < 50000;

-- Increase the salary by 15% for employees with a salary between 55,000 and 600,00
UPDATE employees
SET salary = salary * 1.15
WHERE salary BETWEEN 55000 AND 60000;

-- Increase the salary 17% of all Executives
UPDATE employees
SET salary = salary * 1.17
WHERE Position like "%Executive%";
select * from employees
WHERE Position like "%Executive%";

-- Delete -> DELETE FROM table_name WHERE condition;
DELETE FROM Employees
WHERE Emp_ID = 105;

select * from employees;



