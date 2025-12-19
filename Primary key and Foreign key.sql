-- root password = 7675842766, shell password = lahari

-- primary key :- a key that is not null and unique only single primary key allowed for a table
-- forigen key:- we will make connection between two tabels and multiple forigen key are allowed for single table
-- we can apply both primary key and forigen key in asingle table
-- the primary key defined table called as parent table and the forigen key defined table are called as child table
-- the records of the child a table are must and should be present in the parent table rather than we can't insert in the table
-- the updates in the parent table are applied for the child table
-- if we define onupdate,ondelete no action that means it wil update only on the parent table
-- restrict main if we update the record in the child table then it will check the record the in the child table is present table  it will restrict the operation other wise it will update the operation in the parent table

use university; 

-- creating parent table(student table)
create table student(
id int not null,
name varchar(50) not null,
age tinyint,
class tinyint,
primary key(id)
);

-- insert data into student table
insert into student (id, name, age, class)
values (1, 'ravi', 15, 10),
	   (2, 'siri', 14, 9),
       (3, 'sanju', 14, 8),
       (4, 'raju', 15, 9),
       (5, 'nithya', 15, 10),
       (6, 'chandana', 16, 10);
       
-- creating child table (marks table)
create table marks(
std_id int not null,
course_id int not null,
s1_marks tinyint,
s2_marks tinyint,
s3_marks tinyint,
percentage decimal(4,2) generated always as (((s1_marks + s2_marks + s3_marks) / 300) * 100) stored,
primary key(course_id),
foreign key(std_id) references student(id));

-- insert some data in child table
insert into marks(std_id, course_id, s1_marks, s2_marks, s3_marks)
values (1, 1001, 86, 89, 57),
	   (2, 1002, 68, 88, 95),
       (5, 1005, 75, 85, 65);

-- checking table records
select * from marks;
select * from student;

-- insert one id record that one is not present in parent table
 insert into marks(std_id, course_id, s1_marks, s2_marks, s3_marks)
values (10, 1010, 86, 89, 57);

-- update one record that was present in child table
update student set id = 101
where id =1;

-- update one that was not presented in the child table
update student set id = 10
where id =3;

-- check integrity
-- drop child table
drop table marks;

-- creating child table with cascade actions
-- creating child table (marks table)
create table marks(
std_id int not null,
course_id int not null,
s1_marks tinyint,
s2_marks tinyint,
s3_marks tinyint,
percentage decimal(4,2) generated always as (((s1_marks + s2_marks + s3_marks) / 300) * 100) stored,
primary key(course_id),
foreign key(std_id) references student(id)
on update cascade
on delete cascade);

-- insert some data in child table
insert into marks(std_id, course_id, s1_marks, s2_marks, s3_marks)
values (1, 1001, 86, 89, 57),
	   (2, 1002, 68, 88, 95),
       (5, 1005, 75, 85, 65);

-- update one record that was present int child table
update student set id = 101
where id =1;

-- delete one record that was present in child table
delete from marks
where std_id = 2;

select * from marks;

delete from student
where id = 5;

select * from student;
select * from marks;

-- on update set null :- when we update or delete a particular record then it will update the record as null
drop table marks








