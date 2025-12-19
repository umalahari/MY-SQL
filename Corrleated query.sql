use subquery;

CREATE TABLE Employee1 (
    EmpID INT PRIMARY KEY,
    EmpName VARCHAR(50),
    Age INT,
    Salary DECIMAL(10,2),
    DeptID INT,
    Manager_id int,
    JoinDate DATE,
    FOREIGN KEY (DeptID) REFERENCES Department(DeptID)
);

INSERT INTO Employee1 (EmpID, EmpName, Age, Salary, DeptID, JoinDate, manager_id) VALUES
(1, 'John Doe', 29, 55000, 101, '2020-01-15',1),
(2, 'Sarah Lee', 34, 68000, 102, '2019-09-30',1),
(3, 'Mike Ross', 41, 82000, 103, '2018-03-12',1),
(4, 'Emma Stone', 27, 48000, 104, '2021-07-22',1),
(5, 'Kevin Hart', 31, 60000, 103, '2020-11-01',4),
(6, 'Olivia King', 38, 75000, 102, '2017-05-10',4),
(7, 'Liam Smith', 25, 45000, 101, '2022-02-14',4),
(8, 'Ava Brown', 30, 70000, 104, '2020-08-05',9),
(9, 'David Park', 44, 92000, 103, '2016-12-19',9),
(10, 'Nora Green', 33, 65000, 101, '2021-04-03',9);

select * from employee1;
desc employee1;

-- return employee details who salary is morethan theri 
            -- respective manager salary
select e1.empid, e1.empname, e1.salary, e1.manager_id from employee1 e1 where e1.salary > (select e2.salary from employee1 e2 where e2.empid = e1.manager_id);

-- find employee details whose salary is morethan the average 
         -- salary of their department
select e1.empid, e1.empname, e1.salary, e1.deptid from employee1 e1 where e1.salary > (select avg(e2.salary) from employee1 e2 where e2.deptid = e1.deptid);

-- employees who earn highest salary in their department
select e1.empid, e1.empname, e1.salary, e1.deptid from employee1 e1 where e1.salary = (select max(e2.salary) from employee1 e2 where e2.deptid = e1.deptid);

-- employees who earn lowest salary in their manager
select e1.empid, e1.empname, e1.salary, e1.manager_id from employee1 e1 where e1.salary > (select min(e2.salary) from employee1 e2 where e2.manager_id = e1.manager_id);

	