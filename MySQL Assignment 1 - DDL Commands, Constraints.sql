Create database employee;
USE employee;

Create Table departments (
department_id     INT,
department_name   VARCHAR(100)
);

Create Table employees (
employee_id     INT,  
employee_name   Varchar(50),
gender          enum('M','F'),
age             INT,
hire_date       date,
designation     Varchar(100),
department_id   INT,
location_id     INT,
salary          decimal(10,2)
);

Create Table location (
location_id   INT,
location      Varchar(30)
);

Alter table employees 
Add column email_id varchar(100);

Alter table employees
modify designation varchar(255);

Alter table employees
drop column age;

Alter table employees
Rename column hire_date to date_of_joining;

Rename table departments to department_info; 

Rename table location to locations;

Truncate table employees;

Drop table employees;

Drop database employee;

--to creating the database again with constraints

Create database employee;
USE employee;

Create Table departments (
department_id     INT Primary Key,
department_name   VARCHAR(100) Unique Not null
);

Create Table employees (
employee_id     INT Primary Key,  
employee_name   Varchar(50) Not Null,
gender          enum('M','F'),
age             INT Check (age>18),
hire_date       date Default (Current_date),
designation     Varchar(100),
department_id   INT,
location_id     INT,
salary          decimal(10,2),
Foreign Key(department_id) References departments(department_id),
Foreign Key (location_id) References location(location_id)
);

Create Table location (
location_id   INT Auto_Increment,
location      Varchar(30) Not Null Unique,
Primary Key (location_id)
);




