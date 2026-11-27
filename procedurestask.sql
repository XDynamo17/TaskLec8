create table employees (
    id int primary key identity(1,1),
    firstname varchar(50),
    lastname varchar(50),
    salary decimal(10,2)
);
go

create procedure getallemployees
as
begin
    select *
    from employees;
end;
go

create procedure gethighsalaryemployees
    @minsalary decimal(10,2)
as
begin
    select *
    from employees
    where salary > @minsalary;
end;
go

create procedure addemployee
    @firstname varchar(50),
    @lastname varchar(50),
    @salary decimal(10,2)
as
begin
    insert into employees (firstname, lastname, salary)
    values (@firstname, @lastname, @salary);
end;
go

create table employeelog (
    id int primary key identity(1,1),
    employeeid int,
    action varchar(50),
    actiondate datetime
);
go

create trigger trg_employee_insert
on employees
after insert
as
begin
    insert into employeelog (employeeid, action, actiondate)
    select id, 'insert', getdate()
    from inserted;
end;
go

exec addemployee 'ahmed', 'mohamed', 60000;
go

exec addemployee 'sara', 'ali', 45000;
go

exec addemployee 'omar', 'hassan', 70000;
go

exec getallemployees;
go

exec gethighsalaryemployees 50000;
go

select *
from employeelog;
go