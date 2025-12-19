-- joins are used fto combine two columns from two different tables it is called as joins.
-- there are two types in joins they are
-- inner join syntax :- select table1 column_name, table2 column_name from table1 join_name table2 on condition;
-- example:- select sid,s.name,s.class,m.percentage from student inner join join on s.id = m.std_id;
-- inner join types are the tasks performed by the  inner join will also be performed by equi, non-equi, self joins.
    -- equi join 
    -- non equi join
    -- self join
-- outer join types are
    -- left outer join  or left join
    -- right outer join or right join
    -- full join
-- cross join

use university;
delete table marks1;
create table marks1(
std_id int not null,
course_id int not null,
s1_marks tinyint,
s2_marks tinyint,
s3_marks tinyint,
percentage decimal(4,2) generated always as (((s1_marks + s2_marks + s3_marks) / 300) * 100) stored,
primary key(course_id),
foreign key(std_id) references student(id)
on update cascade
on delete cascade
);

-- insert some data in child table
insert into marks1(std_id, course_id, s1_marks, s2_marks, s3_marks)
values (1, 1001, 86, 89, 57),
	   (2, 1002, 68, 88, 95),
       (5, 1005, 75, 85, 65);

select * from student;
select * from marks;
select student.id,student.name,student.class,marks.percentage from student inner join marks on student.id = marks.std_id;

-- non equi join
select student.id , student.name,student.class,marks.percentage from student,marks where student.id in (1,2,3);

use sakila;
select * from actor;
drop database sakila;

use school;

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
       (3, 1005, 75, 85, 65),
       (4, 1003, 77, 72, 73),
       (5, 1004, 88, 89, 91);

select * from student;
select * from marks;
select student.id,student.name,student.class,marks.percentage from student inner join marks on student.id = marks.std_id;

-- non equi join
select student.id , student.name,student.class,marks.percentage from student,marks where student.id in (1,2,3);

-- equi join
select student.id , student.name,student.class,marks.percentage from student,marks where student.id = 1;

create database joins;

use joins;

CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    city VARCHAR(50)
);

CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    product VARCHAR(100),
    amount DECIMAL(10,2),
    order_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);


INSERT INTO customers (customer_id, first_name, last_name, email, city) VALUES
(1, 'John', 'Smith', 'john@example.com', 'New York'),
(2, 'Emily', 'Johnson', 'emily@example.com', 'Los Angeles'),
(3, 'Michael', 'Brown', 'michael@example.com', 'Chicago'),
(4, 'Sarah', 'Davis', 'sarah@example.com', 'Houston');


INSERT INTO orders (order_id, customer_id, product, amount, order_date) VALUES
(106, 3, 'Keyboard', 45.00, '2024-03-01'),
(107, 2, 'USB Cable', 10.00, '2024-03-05'),
(108, 3, 'Webcam', 70.00, '2024-03-10'),
(109, 1, 'Tablet', 320.00, '2024-03-15'),
(110, 4, 'Office Lamp', 35.00, '2024-03-20'),
(111, 2, 'Phone Charger', 18.00, '2024-03-25'),
(112, 3, 'Microphone', 95.00, '2024-04-01'),
(113, 1, 'External Hard Drive', 85.00, '2024-04-05'),
(114, 4, 'Printer', 160.00, '2024-04-10'),
(115, 2, 'Smartwatch', 200.00, '2024-04-12');

INSERT INTO customers (customer_id, first_name, last_name, email, city) VALUES
(5, 'Jhons', 'Snow', 'snow@example.com', 'New York');

select * from customers;
select * from orders;

-- return all customers details who placed orders
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers right join orders on customers.customer_id = orders.customer_id;

-- return all customers orders
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers left join orders on customers.customer_id = orders.customer_id;

-- return all unique records by using union
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers right join orders on customers.customer_id = orders.customer_id 
union 
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers left join orders on customers.customer_id = orders.customer_id;

-- return all arecords by using union all
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers right join orders on customers.customer_id = orders.customer_id 
union all
select orders.customer_id, concat(first_name,' ',last_name) as fullname,
	   order_id,amount,order_date 
from customers left join orders on customers.customer_id = orders.customer_id;

-- count the each customer total orders
select customers.customer_id, concat(first_name,' ',last_name) as fullname,count(orders.order_id) as total_orders 
from customers left join orders on customers.customer_id = orders.customer_id group by customers.customer_id;

-- find each customer total spend on order
select orders.customer_id, concat(first_name,' ',last_name) as fullname,sum(amount) as total_amount_spend 
from customers right join orders on customers.customer_id = orders.customer_id group by orders.customer_id;

-- find each customers last ordered date
select * from orders;

select orders.customer_id, concat(first_name,' ',last_name) as fullname,max(order_date) as latest_order_date 
from customers right join orders on customers.customer_id = orders.customer_id group by orders.customer_id;

-- find each customers first ordered date
select orders.customer_id, concat(first_name,' ',last_name) as fullname,min(order_date) as latest_order_date 
from customers right join orders on customers.customer_id = orders.customer_id group by orders.customer_id;

-- return all customers details who placed morethan one order
select c.*,count(order_date) from customers as c left join orders as a on c.customer_id=a.customer_id  group by c.customer_id having count(order_date) > 1;

SELECT 
    customers.customer_id,
    CONCAT(first_name, ' ', last_name) AS fullname,
    COUNT(orders.order_id) AS total_orders
FROM customers
LEFT JOIN orders 
    ON customers.customer_id = orders.customer_id
GROUP BY customers.customer_id, first_name, last_name;
 











 