use it_company;

select * from employee2;
-- creating new table from an existing table
-- syntax: 
-- create table new_table_name as 
-- select * from source table_name

create table employee2_backup as
select * from employee2;

-- select the employee2_backup table
select * from employee2_backup;

-- creating new table using an existing table  and selecting only particular columns
create table emp_ids as
select Id,Dept from employee2;

-- checking the newly created table records
select * from emp_ids;
describe employee2_backup;
describe employee2;

-- creating new table and selecting some records from an existing table
create table it_employees as 
select * from employee2
where dept = "it";
select * from it_employees;
describe it_employees;

-- coping the structure of the table
create table employee2_structure
select * from employee2
where 1=0; 

-- checking the structure 
select * from employee2_structure;

-- approch 2 for copying the structure of table
create table employee2_structure1
select * from employee2;

-- to delete all records from table
truncate table employee2_structure1;
select count(*) from employee2_structure1;

-- computed column -A column value which is derived from existed column values
create table orders(
id int auto_increment,
price int  unsigned not null ,
quantity int unsigned not null,
total_price int generated always as(price*quantity) stored,
primary key(id)
);

-- inserting values for price and quantity
insert into orders(price,quantity)
values (10,2), (20,3),(19,6);

-- select records in orders table
select * from orders;
alter table orders 
add sum_to_numbers int generated always as(price+quantity) stored;

alter table orders
drop column sum_to_numbers1;

alter table orders
add column total_elements int default(100);

alter table orders
add remeining_ele int generated always as(total_elements-quantity) stored;

describe orders;

-- updating record
select * from employee2;

-- adding new column
alter table employee2
add annual_income int generated always as (salary*12);

-- increse it dept salary to 2000
-- syntax:- update table_name set col_name=value/expression where condition
-- deable the safe mode for updates
set sql_safe_updates=0;
update employee2 set salary=salary+2000
where dept="it";

-- selecting the it dept table
select * from employee2
where dept ="it";

update employee2 set annual_income=450000
where id=7;
-- 14:16:38	update employee2 set annual_income=450000 where id=7	Error Code: 3105. The value specified for generated column 'annual_income' in table 'employee2' is not allowed.	0.016 sec

-- delete records
-- syntax:- delete from table_name where condition
-- delete record where salary is lesserthen 30000
delete from employee2
where salary < 30000;

select * from employee2;

set autocommit =1;

-- delete records of sales dept whose salary is more than 40000
delete from employee2
where dept="sales" and salary >40000;
commit;

-- delete vaishu record
delete from employee2
where name="vaishu";
select * from employee2;
