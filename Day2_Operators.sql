-- Data Query Languafe(DQL) -> SELECT with OPERATORS
use class;
select * from emp;

-- Operators
select count(*) as CountOf_emp from emp;
select sum(Salary) as SumOf_Sal from emp;
select Country,
sum(Salary) as SumOf_Sal,
min(Salary) as MinOf_Sal,
max(Salary) as MaxOf_Sal,
avg(Salary) as AvgOf_emp,
count(*) as CountOf_emp
from emp group by Country;

-- Comparison Operator
select * from emp
where Salary = 68000;
select * from emp
where Salary <= 68000;
select * from emp
where Salary >= 68000;
select * from emp
where Salary <> 68000; -- Note: <> or !=

-- Logical Operator
select * from emp
where Salary < 68000 or Salary > 75000;
select * from emp
where Salary < 72000 and Emp_ID = 103;

-- Membership Operator
select * from dept;
select * from dept
where Dep_Name in ('Sales', 'Marketing');
select * from dept
where Dep_Name not in ('Sales', 'Marketing');

-- Between Operator
select * from emp
where Salary between 68000 and 80000;
select * from emp
where Salary not between 68000 and 80000;

-- Like Operator(Wildcard)
-- Starts with A
SELECT * FROM emp 
WHERE F_Name LIKE 'B%';

-- Ends with e
SELECT * FROM emp 
WHERE F_Name LIKE '%e';

-- Contains a
SELECT * FROM emp 
WHERE F_Name LIKE '%a%';

select * from emp
where Positions like "Sales%";
select * from emp
where L_name like "%r%";

-- Task
-- Does not start with A
Select * From emp 
WHERE F_Name NOT LIKE 'A%';

-- Does not contain with A
Select * From emp 
WHERE F_Name NOT LIKE '%A%';

-- Does not end with A
Select * From emp 
WHERE F_Name NOT LIKE '%A';

-- Second character is o
Select * From emp 
WHERE F_Name LIKE '_o%';

-- Third character is a
Select * From emp 
WHERE F_Name LIKE '__a%';

-- Contains exactly five characters
Select * From emp 
WHERE F_Name LIKE '_____';

Select * From emp
where Salary < 68000 and Country = 'USA';

Select * From emp
where Salary > 65000 and Dep_ID = 1;

Select * From emp
where Salary < 72000 or Positions like 'Sales Executives';

-- Null Operator
-- Rows with Null
Select * From emp
where Man_ID is null;

-- Rows without null
Select * From emp
where Man_ID is not null;
