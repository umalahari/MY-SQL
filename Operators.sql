-- creating a database
create database university;

-- using database
use university;

-- creating a table
create table ECE_students(
std_id int auto_increment PRIMARY KEY,
name varchar(50) unique,
age int not null,
sub_1_marks int not null,
sub_2_marks int not null,
sub_3_marks int not null
);
describe ECE_students;

insert into ECE_students(name,age,sub_1_marks,sub_2_marks,sub_3_marks)
values
  ("uma", 22,75, 79, 81),
  ("Lahari", 23, 77, 78, 85),
  ("priya", 24, 79, 75, 72),
  ("anil", 22, 55, 86, 91),
  ("venkat", 23, 55, 77, 66),
  ("sudheer", 22, 84,91,92);

select * from ECE_students;

  
  -- add 5 marks to sub_1_marks for each students
 -- variable defintion
 set @bonus_marks = 5;
 -- turn off the safe update mode
 set SQL_SAFE_UPDATES = 0;
 update ece_students set sub_1_marks = sub_1_marks + @bonus_marks;
 
 select * from ece_students;

-- updating sub_1_marks again
update ece_students set sub_1_marks = sub_1_marks + @bonus_marks;

-- add constraints
alter table ece_students modify sub_3_marks int check(sub_3_marks < 101);

select * from ece_students;

-- computed column percentage
alter table ece_students add column percentage float(4,2)
generated always as(((sub_1_marks + sub_2_marks + sub_3_marks)/300)  * 100);



-- Relational Operators
-- operators :- =, <, >,<=, >= != or <>
-- 1.find all records where students age is 19
select * from ece_students where age = 19;

-- 2. find all records where sub_1_marks morethan 75 marks
select * from ece_students where sub_1_marks > 75;

-- 3.find all records where percentage lesserthen 70
select * from ece_students where percentage < 70;

-- 4.find all records where percentage morethan or equal to 65 
select * from ece_students where percentage >= 65;

-- 5.find all recors where percentage lesserthan or equal to 70
select * from ece_students where percentage <= 70;
select * from ece_Students where not percentage > 70;

-- 6.find all records where age not equal to 19
select * from ece_students where age != 19;
select * from ece_students where not age = 19;
 
-- Logical Operators:- AND, OR, NOT

-- 1.return all records both sub_1_marks and sub_2_marks are more than 75
           -- sort by sub_1_marks in descnding order
select * from ece_students where sub_1_marks > 75 and sub_2_marks > 75 
order by sub_1_marks desc;

-- 2.select records either sub_3_marks lesserthan 75 or percentage more than 75
		-- sort by name in ascending order
select * from ece_students where sub_3_marks > 75 or percentage > 75
order by name ASC;



-- Bitwise Operator:-&,|,^,<<,>>,~
select 10 & 2 as bitwise_and,
	   10|2 as bitwise_or,
       10 ^ 2 as bitwise_xor,
       10 << 3 as leftshift,
       10 >> 2 as rightshift,
       cast(~ 10 as signed) as bitwise2s_com;
     


-- String Operators:LIKE, NOT LIKE, RLIKE
-- "%" - it selects zero or more characters
-- "_" - it selects exactely one character

select * from ece_students;

-- return all records where name starts with 's'
select * from ece_students where name like 's%';

-- return  all records where name ends with'i'
select * from ece_students where name like '%i';

-- return all records where name ends with 'i' and length is 4
select * from ece_students where name like '___i';

-- return all records where name second character  is 'i'
select * from ece_students where name like '_m%';

-- return all records if name contains 'i'
select * from ece_students where name like '%i%';


select * from ece_students where name rlike '[r]';

-- returns records if name start wiht 's' and ends with 'i'
select * from ece_students where name rlike '^s.*i$';

-- return records if name ends with 'i'
select * from ece_students where name rlike 'i$';

-- return records if name length is 4
select * from ece_students where name rlike '^.{4}$';
select * from ece_students where name rlike '^[a-z]{4}$';

-- return records if name length is 4 to 6 and starts with 's'
select * from ece_students where name rlike '^s.{4,6}';

-- returns records if name not start with 's'
select * from ece_students where name not like 's%'; 
select * from ece_students where name rlike '^[^s]'; 

-- return if name contains either 's' or 'i'
select * from ece_students where name rlike '[si]';



 









