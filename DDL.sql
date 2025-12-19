performance_schema-- creating new database
-- syntax: CREATE DATABASE database_name;
CREATE DATABASE IT_Company;

-- Creates the New  database if database not exists
CREATE DATABASE IF lahariNOT EXISTS IT_Company;

CREATE DATABASE IF NOT EXISTS NON_IT_Company;

-- use database syntax : USE Database_name
USE IT_Company;
-- Creating new table
-- SYntax: CREATE TABLE tablename(col_name1 datatype, col_name2 datatype);
CREATE TABLE employees(
emp_id INT,
Name CHAR(30),
Age INT 
);

select  * from employees;
-- it describe the table structure
DESCRIBE employees;

-- Add new column to an existing table
-- Syntax :ALTER TABLE table_name ADD COLUMN Col_name datatype;
ALTER TABLE employees ADD COLUMN salary int;
DESCRIBE employees;

ALTER TABLE employees ADD  salary2 int;
DESCRIBE employees;

-- Drop the column from a existing table
-- Syntax: ALTER TABLE table_name DROP COLUMN col_name;
ALTER TABLE employees DROP COLUMN salary2;

-- Renaming the table name 
-- Synatax:- RENAME OLD_table_name TO New_table_name;
RENAME TABLE employees TO Employees_info;
DESCRIBE Employees_info;

-- Renaming the column name
-- Syntax: ALTER TABLE table_name RENAME COLUMN old_col_name TO New_col_name;
ALTER TABLE Employees_info
RENAME COLUMN Name TO EMP_NAME;
DESCRIBE Employees_info;

-- Modify the column datatype
-- Syntax: ALTER TABLE table_name MODIFY col_name NEW_datatype;
 ALTER TABLE employees_info MODIFY EMP_NAME VARCHAR(50);
 DESCRIBE Employees_info;
 
 -- Drop  the database if exists
 DROP DATABASE IF EXISTS non_it_company;
 

