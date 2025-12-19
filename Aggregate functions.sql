-- Aggregate functions :- by using we can return the summery of total records
      -- count() :- to count all records with group by and with out group by it works on all records
      -- sum() :- it returns the sum of all values
      -- Avg() :- it returns the average of the all values
      -- max() :- it returns the maximum value from all records
      -- min() :- it returns the minimum value from all records
-- Set operators :- to combine the two or more select query results
     -- union() :- it returns the values by removing duplicate values from the data
     -- union all() :- it returns all values even the data contains duplicate values
     -- intersect() :- it returns the common values from two queries
     -- except() :- it returns only table_1 records those are not in table_2

-- select database
use dql_database;

-- find the total employees count in employees table
select count(*) from employees;

-- find total salary company spend on employees
select sum(salary) from employees;

-- find the average salary of total employees
select avg(salary) from employees;

-- find the maximum salary company providing
select max(salary) from employees;

-- find the minimum salary in employees table
select min(salary) from employees;

-- find the salary spending on department_id 50
select sum(salary) from employees where department_id = 50;

-- find the total employees present under the 101 managerid
select * from employees where manager_id = 101;

select * from employees;


-- find total emnployees in each department
select job_id,count(*) from employees group by job_id;

-- find total salaries, maximum_salary and minimum salary in each manager_id
select manager_id,sum(salary) as total_salary, max(salary) as maximum_salary,min(salary) as minimum_salary from employees group by manager_id;

-- return total employee count as managerid and department id and sort by
            -- total employees in descending order
select manager_id, department_id,count(*) as total_employees from employees group by manager_id , department_id order by total_employees desc;

-- find the departments where total salary is morethan 35000
select job_id,sum(salary) as total_salary from employees group by job_id having sum(salary) > 35000;

-- find employees count where salary morethan 10000
select count(*) as employees_count from employees where salary > 10000 group by department_id;

-- find employees count where average salary of each group more than
	-- 7000 as well as each employee salary is lessthan 10000
select department_id, avg(salary) from employees where salary < 10000 group by department_id having avg(salary) > 7000;
    

    
    
    
    
      