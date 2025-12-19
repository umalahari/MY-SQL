-- Views :- it is nothing but a virtual table here we are storing definition of the query of the table
create database  views;
use views;

CREATE TABLE Department (
    DeptID INT PRIMARY KEY,
    DeptName VARCHAR(50),
    Location VARCHAR(50)
);

INSERT INTO Department (DeptID, DeptName, Location) VALUES
(101, 'Human Resources', 'New York'),
(102, 'Finance', 'Chicago'),
(103, 'IT', 'San Francisco'),
(104, 'Marketing', 'Boston');


CREATE TABLE Employee (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    DeptID INT,
    JoinDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Employee (EmpID, EmpName, Age, Salary, DeptID, JoinDate) VALUES
(1, 'John Doe', 29, 55000, 101, '2020-01-15'),
(2, 'Sarah Lee', 34, 68000, 102, '2019-09-30'),
(3, 'Mike Ross', 41, 82000, 103, '2018-03-12'),
(4, 'Emma Stone', 27, 48000, 104, '2021-07-22'),
(5, 'Kevin Hart', 31, 60000, 103, '2020-11-01'),
(6, 'Olivia King', 38, 75000, 102, '2017-05-10'),
(7, 'Liam Smith', 25, 45000, 101, '2022-02-14'),
(8, 'Ava Brown', 30, 70000, 104, '2020-08-05'),
(9, 'David Park', 44, 92000, 103, '2016-12-19'),
(10, 'Nora Green', 33, 65000, 101, '2021-04-03');

select * from department;
select * from employee;

-- syntax for  create view: create view view_nmae as 
--							select column_name from table_name
--                            where condition;
                            
-- create employee view
create view employee_view as select empid, empname, deptid, joindate from employee;

-- select data from employee_view
select * from employee_view;   

-- insert one record ito employee table
INSERT INTO Employee (EmpID, EmpName, Age, Salary, DeptID, JoinDate) VALUES
(11, 'Uma Lahari', 29, 55000, 101, '2020-01-15');

-- check view data
select * from employee_view;

-- create higher_salary employee
create view higher_salary as select empid, empname, deptid, salary from employee where salary > 60000;

-- check higher_salary_employee view table data
select * from higher_salary;

create view employee_info as
select e.empid, e.empname, e.deptid, d.location, d.deptname from employee as e left join department as d on e.deptid = d.deptid; 

select * from employee_info;

select e.empid, e.empname, d.deptname, d.location from employee e left join department as d on e.deptid = d.deptid;	

-- select employees those are belogs to newyork location
select  * from employee_info where location = 'new york';				
   
-- alter the employee_info view
alter view employee_info as select empid, empname, deptid from employee;

select * from employee_info;

-- delete higher_salary_employee view
drop view higher_salary;

create view employee_view as select empid, empname, deptid, joindate, salary from employee;

update employee_info set deptid = 103 where empid = 4; 

select * from employee_view;


