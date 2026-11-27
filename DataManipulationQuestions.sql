Select *
From Employees;

Select Name, Salary 
From Employees;

Select DeptName
From Employees 
Where DeptName='Accounting';

Select Distinct DeptName
From Employees;

select top 5 *
from Employees;

select *
From Employees
Order By Salary Desc;

Select *
From Employees
Order By salary 
Offset 2 Rows
Fetch next 10 rows only;

Select AVG(Salary)
From EMPLOYEES;

Select MAX(salary), MIN(Salary)
From Employees;

Select Top 3 Salary
From Employees
Order by Salary DESC;

Select *
From Employees
order by Name ASC;

Select *
From Employees
order by Salary DESC
Offset 1 row 
Fetch next 5 rows only;

Select SUM(Salary)
From Employees;

Select *
From employees
Where Salary between 40000 and 60000 
order by Salary ASC;


