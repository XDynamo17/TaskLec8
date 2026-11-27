CREATE DATABASE CompanyDB;
GO

USE CompanyDB;
GO

CREATE SCHEMA Sales;
GO

CREATE SEQUENCE Sales.emp_id
    START WITH 1
    INCREMENT BY 1;
GO

CREATE TABLE Sales.employees (
    employee_id INT PRIMARY KEY DEFAULT (NEXT VALUE FOR Sales.emp_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    salary DECIMAL(10, 2)
);
GO

ALTER TABLE Sales.employees
ADD hire_date DATE;
GO