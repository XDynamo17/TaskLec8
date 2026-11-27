Select *
From Sales.employees;

Select first_name, last_name
From Sales.employees;

Select first_name + ' ' + last_name as [full name]
from Sales.employees;

Select AVG(Salary)
From Sales.employees

select *
From Sales.employees
where salary>50000;

Select *
from Sales.employees
where YEAR(hire_date)=2020;

Select *
From Sales.employees
WHERE last_name like 'S%';

Select top 10 *
from Sales.employees
order by salary DESC;

Select *
from Sales.employees
Where salary>=40000 and salary<=60000;

Select *
From Sales.employees
Where first_name like '%man%' or last_name like '%man%';

Select *
From Sales.employees
Where hire_date is NULL;

Select *
From Sales.employees
Where salary in (40000,45000,50000);

Select *
From Sales.employees
Where hire_date between '2020-01-01' and '2021-01-01';

Select *
From Sales.employees
order by salary DESC;

Select Top 5 *
from Sales.employees 
order by last_name ASC;

Select *
From Sales.employees
where salary>55000 and YEAR(hire_date)=2020

Select *
From Sales.employees
Where first_name='John' or first_name='Jane'

Select *
From Sales.Employees
Where Salary <= 55000 and hire_date > '2022-01-01';

Select *
From Sales.Employees
Where Salary>(Select AVG(Salary) From Sales.employees);

SELECT *
From Sales.Employees
order by Salary DESC
offset 2 rows
Fetch next 5 rows only; 

SELECT *
From Sales.Employees
where hire_date> '2021-01-01'
order by first_name ASC

SELECT *
From Sales.employees
Where Salary > 50000
  AND last_name not like 'A%';

SELECT *
From Sales.employees
Where Salary is not null;

SELECT *
From Sales.employees
Where  (first_name like '%e%' or first_name like '%i%' or last_name like '%e%' or last_name like '%i%')
  and Salary > 45000;

Create table departments(
department_id int primary key,
department_name VARCHAR(50),
manager_id int,
foreign key (manager_id) references Sales.employees(employee_id)
);

alter table sales.employees
ADD department_id int,
foreign key (department_id)
references departments(department_id);

select sales.employees.first_name, sales.employees.last_name, departments.department_name
from sales.employees
inner join departments
on sales.employees.department_id = departments.department_id;

select sales.employees.first_name, sales.employees.last_name, sales.employees.department_id
from sales.employees
left join departments
on sales.employees.department_id = departments.department_id
where departments.department_id is null;

select departments.department_name,
       count(sales.employees.employee_id) as employee_count
from departments
left join sales.employees
on departments.department_id = sales.employees.department_id
group by departments.department_name;

select sales.employees.first_name, sales.employees.last_name, sales.employees.salary, departments.department_name
from sales.employees
inner join departments
on sales.employees.department_id = departments.department_id
inner join (select department_id, max(salary) as highest_salary
    from sales.employees
    group by department_id
) as highest
on sales.employees.department_id = highest.department_id
and sales.employees.salary = highest.highest_salary;
