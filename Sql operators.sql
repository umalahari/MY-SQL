use it_company;

-- create new table
create table employee2(
Id int auto_increment,
Name varchar(40) Not null,
Gender enum("Male","Female") Not null,
Dept varchar(20) Not null,
Salary int unsigned Not null,
primary key(Id)
);

alter table employee2 add column Age tinyint Not null;
Describe employee2;

-- inserting records
INSERT INTO employee2 (Name, Age, Gender, Dept, Salary)
VALUES
  ('Lahari', 24, 'Female', 'IT', 45000),
  ('Mithra', 24, 'Male', 'Sales', 55000),
  ('Nithya', 24, 'Female', 'IT', 35000),
  ('Lakshmi', 24, 'Female', 'Sales', 45000),
  ('Uma', 24, 'Female', 'IT', 65000),
  ('Devika', 24, 'Female', 'Sales', 75000),
  ('Vaishu', 24, 'Female', 'IT', 85000),
  ('Vishnu', 24, 'Female', 'Sales', 25000),
  ('Chandana', 24, 'Female', 'IT', 40000),
  ('Sadhika', 24, 'Female', 'Sales', 39000),
  ('Bhavani', 24, 'Female', 'IT', 95000),
  ('Dhana', 24, 'Female', 'Sales', 100000);
  
  -- select the name and dept from employee2 table
  select name,dept from employee2;
  
  -- select only It dept records
select  Id, name, salary from employee2
where dept = "IT";

 -- select the It and Sales dept records
 select * from employee2
 where dept = "It" or dept="Sales";
 
 -- select records where salary more than 30000
 select name, dept from employee2
 where salary >30000;
  
  -- select It records and whose salary more than 30000
  select id, name from employee2
  where dept="It" and salary>30000;
  
  select * from employee2
  where dept="it" and salary >30000;
  
  update employee2 set salary=55000
  where id =5;
  
  select * from employee2;
  