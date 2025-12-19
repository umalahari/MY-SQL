-- use database
use it_company;

-- creating a new table with constraints
create table employee(
Emp_id int auto_increment,  -- column level constraints
Name varchar(40) not null,  -- column level constraints
Age tinyint,
Department varchar(20),
Salary int unsigned not null,   -- column level constraints
Gender enum("Male", "Female", "Other"),
Location varchar(25) default "INDIA",  
primary key(Emp_id),   -- table  level constraints 
check (Age > 18)     -- table  level constraints 
);

-- description of a table
describe employee;

-- insert rows into table
INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Lahari", 24, "CSE", 25000, "Female", "Hyderabad"),
("Uma", 23, "IT", 32000, "Female", default),
("Nithya", 23, "HR", 45000, "Female", default);

select * from employee;

-- inserting name as null
INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values(" ", 24, "CSE", 25000, "Female", "Hyderabad");

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values(Null, 24, "CSE", 25000, "Female", "Hyderabad");

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Navya", 16, "CSE", 25000, "Female", "Hyderabad");

-- inserting department as null
INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Navya", 24, NULL,25000, "Female", "Hyderabad");

-- inserting record salary as negative value
INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Navya", 24, "Sales",-25000, "Female", "Hyderabad");

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Nidhi", 28, "Sales",25000, "F", "Hyderabad");

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("Nidhi", 28, "Sales",25000, "Female", "Hyderabad");

select * from employee;

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location)
Values("vishika", NULL,"Sales",25000, "Female", "Hyderabad");

alter table employee add education varchar(30) default "B.Tech";
describe employee;

INSERT INTO employee(Name, Age, Department, Salary, Gender, Location,education)
Values("Lahari", 24, "CSE", 25000, "Female", "Hyderabad","DA");
alter  table employee drop column branch;


use bank1;
select * from accounts;