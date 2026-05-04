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

USE employee;

INSERT INTO departments (department_id, department_name) VALUES
(1, 'Software Development'),
(2, 'Marketing'),
(3, 'Data Science'),
(4, 'Human Resources'),
(5, 'Product Management'),
(6, 'Content Creation'),
(7, 'Finance'),
(8, 'Design'),
(9, 'Research and Development'),
(10, 'Customer Support'),
(11, 'Business Development'),
(12, 'IT'),
(13, 'Operations');

INSERT INTO location (location) VALUES
('Chennai'),
('Bangalore'),
('Hyderabad'),
('Pune');

INSERT INTO employees (employee_id, employee_name, gender, age, hire_date, designation, department_id, location_id, salary) VALUES
(5001, 'Vihaan Singh', 'M', 27, '2015-01-20', 'Data Analyst', 3, 4, 60000),
(5002, 'Reyansh Singh', 'M', 31, '2015-03-10', 'Network Engineer', 12, 1, 80000),
(5003, 'Aaradhya Iyer', 'F', 26, '2015-05-20', 'Customer Support Executive', 10, 2, 45000),
(5004, 'Kiara Malhotra', 'F', 29, '2015-07-05', NULL, 8, 3, 70000),
(5005, 'Anvi Chaudhary', 'F', 25, '2015-09-11', 'Business Development Executive', 11, 1, 55000),
(5006, 'Dhruv Shetty', 'M', 28, '2015-11-20', 'UI Developer', 8, 2, 65000),
(5007, 'Anushka Singh', 'F', 32, '2016-01-15', 'Marketing Manager', 2, 3, 90000),
(5008, 'Diya Jha', 'F', 27, '2016-03-05', 'Graphic Designer', 8, 4, 70000),
(5009, 'Kiaan Desai', 'M', 30, '2016-05-20', 'Sales Executive', 11, 3, 55000),
(5010, 'Atharv Yadav', 'M', 29, '2016-07-10', 'Systems Administrator', 12, 4, 80000),
(5011, 'Saanvi Patel', 'F', 28, '2016-09-20', 'Marketing Analyst', 2, 1, 60000),
(5012, 'Myra Verma', 'F', 26, '2016-11-05', 'Operations Manager', 13, 2, 95000),
(5013, 'Arnav Rao', 'M', 33, '2017-01-20', 'Customer Success Manager', 10, 3, 75000),
(5014, 'Vihaan Mohan', 'M', 30, '2017-03-10', 'Supply Chain Analyst', 10, 2, 60000),
(5015, 'Ishaan Kumar', 'M', 27, '2017-05-20', 'Financial Analyst', 7, 1, 85000),
(5016, 'Zoya Khan', 'F', 31, '2017-07-05', 'Legal Counsel', 4, 4, 100000),
(5017, 'Kabir Nair', 'M', 28, '2017-09-11', 'IT Support Specialist', 12, 2, 80000),
(5018, 'Ishan Mishra', 'M', 25, '2017-11-20', 'Research Scientist', 9, 3, 75000),
(5019, 'Ishika Patel', 'F', 29, '2018-01-15', 'Talent Acquisition Specialist', 4, 4, 55000),
(5020, 'Aarav Nair', 'M', 32, '2018-03-05', 'Software Engineer', 1, 1, 90000),
(5021, 'Advik Kapoor', 'M', 26, '2018-05-20', 'Finance Analyst', 7, 3, 85000),
(5022, 'Aadhya Iyengar', 'F', 28, '2018-07-10', 'HR Specialist', 4, 4, 60000),
(5023, 'Anika Paul', 'F', 30, '2018-09-20', 'Public Relations Specialist', 2, 2, 70000),
(5024, 'Aryan Shetty', 'M', 27, '2018-11-05', 'Product Manager', 5, 1, 95000),
(5025, 'Avni Iyengar', 'F', 31, '2019-01-20', 'Data Scientist', 3, 4, 100000),
(5026, 'Vivaan Singh', 'M', 29, '2019-03-10', 'Business Analyst', 3, 2, 75000),
(5027, 'Ananya Paul', 'F', 32, '2019-05-20', 'Content Writer', 6, 3, 60000),
(5028, 'Anaya Kapoor', 'F', 26, '2019-07-05', 'Event Coordinator', 6, 1, 60000),
(5029, 'Arjun Kumar', 'M', 33, '2019-09-11', 'Quality Assurance Analyst', 12, 2, 80000),
(5030, 'Sara Iyer', 'F', 28, '2019-11-20', 'Project Manager', 5, 1, 90000);
 
 -- Distinct Values:
Select Distinct salary From employees;

--Alias (AS):
Select age Employee_Age, salary Employee_Salary From employees;

--Where Clause & Operators:
Select hire_date, salary From employees
Where salary > 50000 And hire_date > "2016-01-01" ;

--ORDER BY:
Select department_id, salary From employees
Order By 
department_id Asc, salary Desc;

--LIMIT:
Select * From employees
Where hire_date Between "2018-01-01" And "2018-12-31"
Order By hire_date Asc
Limit 5;

--Aggregate Functions:
Select SUM(salary) AS Finace_salary
From Employees
Where department_id = '7';

Select Min(age) Minimum_age From employees;

--GROUP BY:
Select location_id, Max(salary) From employees
Group By location_id;

Select Avg(salary) Analyst_salary From employees
Group by designation = "Analyst";

--Having
Select department_id, Count(*) From employees
Group by Department_id
Having Count(*) <3 ;

Select location_id, Avg(age) From employees
Where gender = "F"
Group By location_id
Having Avg(age) < 30;

--Joins
--Inner
Select e.employee_name, e.designation, d.department_name From employees e
Inner Join departments d
On 
e.department_id = d.department_id;

--Left
Select d.department_name, Count(employee_id) total_employees From departments d
Left Join employees e
On
d.department_id = e.department_id
Group by d.department_name;

--Right
Select l.location, e.employee_name From employees e
Right Join location l
On
e.location_id = l.location_id;


