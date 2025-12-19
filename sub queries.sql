-- Sub query : A query contining another query it also called as inner query
-- sub query is to mentioned inthe paranthsis it will execute first
-- there are three types of sub queries they are
-- single row :- it will return only one single values as result these are called as single row sunquery in this we will use comparssion operator(<,>,=,<=,>=,!=)
-- multi row :- this sub query returns multiple values as result based on that values outer query will evaluate here we use IN,ANY,ALL operators 
-- nested subquery :- a subquery contining another subquery 

create database subquery;
use subquery;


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

-- find the average salary of employees
select avg(salary) as average from employee;

-- find employee records those are as salary is morethan average salary
select * from employee where salary > 66000;
select * from employee where salary > (select avg(salary) from employee);

-- find the max salary inthe table
select max(salary) from employee;

-- finding the all details of the maximum salary
select * from employee where salary = (select max(salary) from employee);
select * from employee where salary = 92000;

-- find the employees detail those who are working with david park department
select deptid from employee where salary = 92000;
select * from employee where deptid = 103;
select * from employee where deptid = (select deptid from employee where empname = 'david park');
select * from employee where deptid = (select deptid from employee where empname = 'david park') and empname <> 'david park';

-- find the empoyee details those who are working in newyork
select * from employee where deptid = 101;
select * from department where location = 'new york';
select * from employee where deptid = (select deptid from department where location = 'new york');

-- find the total salary of new york and chicago and sort by descending order
select deptid, sum(salary) as total_salary from employee where deptid in (select deptid from department where location in ('new york','chicago')) group by deptid order by total_salary; 

-- find employee details those salary is morethan all employee salary 
               -- in 101 department
select * from employee where salary > any (select salary from employee where deptid = 101);
select  max(salary) from employee where deptid = 101;

select * from employee where salary > all (select salary from employee where deptid = 101);
select * from employee where deptid = 101;
select * from employee where salary = (select max(salary) from employee where deptid = 101);

-- Correlated sub query
-- the inner query result will be based on the outer query value
alter table employee add column manager_id int;
desc employee;
select * from employee;















