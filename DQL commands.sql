-- create database
create database dql_database;

-- selecting dataset
use dql_database;

-- checking total records count
select count(*) from tips;

-- describe the dataset
desc tips;

-- select records ofsex size is 2
select * from tips
where size = 2;

-- total size records count
select count(*) from tips
where size = 2;

-- sum of total_bill of records of size 2
select count(*) as  "total records" from tips 
where size = 2;

select count(*) as  "total records", sum(total_bill) as total_bill , min(total_bill) as minimun_bill, max(total_bill) as maximum_bill,avg(total_bill) as average_bill from tips 
where size = 2;

-- sum of the bills between sizes 2 and 5
-- syntax:- SELECT SUM(salary) AS total_salary
-- WHERE salary BETWEEN starting_range AND ending_range;

select sum(total_bill) as total_bill, min(total_bill) as minimum_bill, max(total_bill) as maximum_bill, avg(total_bill) as average_bill from tips
where size between 2 and 5;

select * from tips
where size between 2 and 5;

select count(*) as "total records" from tips
where size between 2 and 5;

-- getting the count of each item from the selected items
-- syntax:- SELECT size, COUNT(*) AS "count_per_size"
-- FROM tips
-- WHERE size BETWEEN 2 AND 5
-- GROUP BY size
-- ORDER BY size;
SELECT size, COUNT(*) AS "count_per_size"
FROM tips
WHERE size BETWEEN 2 AND 5
GROUP BY size
ORDER BY size;

select count(*) from tips
where size = 2;
desc tips;

-- ddl queries
-- change column name from sex to gender
alter table tips rename column sex to gender;
select * from tips;
-- dql queries
-- select size, time, day, tip
select size,time,day,tip from tips;

-- fetch records which one has smoker is yes
select * from tips where smoker ="yes";

-- fetch records which one is smoker and size=3
select * from tips where smoker="yes" and size =3;

-- fetch records size which are size in (2,3,4)
select * from tips where size between 2 and 4;

-- fetch records which are tip in between(10-20)
select * from tips where tip between 10  and 20;

-- fetch records which are day in (sunday, monday,saturday) and smoker is yes
select * from tips where day ="sun" or day= "mon" or day= "sat" and smoker ="yes";

--  fetch records which are not smoker with gender in male
select * from tips where smoker="no" and gender="male";

-- fetch records count of non-smoke with dinner time
select * from tips where time="dinner";
select count(*) from tips where smoker="no" and time="dinner";

-- fetch records avarage of non smoker with not in size of(2,3,6)
select avg(total_bill) from tips where smoker="no" and size not in (2,3,6);

-- fetch records count as total records,min_bill as minimum bill, max_bill as maximum bill of smokers with size of 2 or 3
select count(*) as "total records", min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" from tips where smoker="yes" and size = 2  or size = 3;

-- fetch records of aggregate value of size 2
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips where size=2;

-- fetch records of aggregate value of size 3
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips where size=3;

-- fetch records of aggregate value of size 4
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips where size=4;

-- fetch records of aggregate value of size 5
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips where size=5;

-- fetch records of aggregate value of size 6
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips where size=6;

-- fetch records of all aggregate values of 2 to 6
SELECT COUNT(*) AS "total records",min(total_bill) as "minimum bill", max(total_bill) as "maximum bill" 
FROM tips
WHERE size BETWEEN 2 AND 6
group by size
order by size;

-- group by queries
-- count total records of each group of size
select size,count(*) "total records" from tips group by size;
select size,count(*) as  "total records" from tips group by size;
select size, count(size) as "total records" from tips group by size;
-- count total records of smoker group
select  smoker,count(*) "total records" from tips group by smoker;
select  smoker,count(*) as "total records" from tips group by smoker;
select  smoker,count(smoker) as "total records" from tips group by smoker;

-- total bills of smoker
select smoker,sum(total_bill) from tips group by smoker;

-- total bills of gender
select gender,sum(total_bill) from tips group by gender;

-- total bills of gender with size 2
select gender, sum(total_bill) from tips where size= 2 group by gender;



-- select time,day,size and tip from tips table
select time,day,size ,tip from tips;

-- select all columns from tips table
select * from tips;

-- fetch records which are size 3
select * from tips where size = 3;

-- fetch records which are size3 and gender is female
select * from tips where size =3 and gender = "female";

-- fetch records which are dinner time and gender is female
select * from tips where time="dinner" and gender="female";

-- fetch records which are gender is male and size in (2,3,4)
select * from tips where gender = "male" and size between 2 and 4;

-- fetch records which are total bill in the range of 20-30
select * from tips where total_bill between 20 and 30;

-- total records count of day in (fri,sat,sun) with dinner time
select count(*) from tips where day in ("fri","sat","sun") and time = "dinner";

-- total records count of day is sun with size 3 and day is sat with size 4
select count(*) from tips where day ="sun" and size = 3 or day ="sat" and size = 4;
select count(*) from tips where (day ="sun" and size = 3) or (day ="sat" and size = 4);

-- fetch the followings details to all size with specified or
             -- total bill as total bill of size 2
             -- min bill as minimum bill of size = 2 
             -- max bill as maximum bill of size = 2
select count(*), sum(total_bill) as "total bill" ,max(total_bill) as "maximum bill", min(total_bill) as "minimun bill" from tips where size =2;
-- for size 3 male 
select count(*), sum(total_bill) as "total bill" ,max(total_bill) as "maximum bill", min(total_bill) as "minimun bill" from tips where size =3 and gender ="male";

-- for size 4  not in (sat,sun,mon)
select size,count(*), sum(total_bill) as "total bill" ,max(total_bill) as "maximum bill", min(total_bill) as "minimun bill" from tips where size =4 and day not in ("sat","sun","mon");

-- for size 5 male non-smokers
select size,count(*), sum(total_bill) as "total bill" ,max(total_bill) as "maximum bill", min(total_bill) as "minimun bill" from tips where size =5 and gender="male" and smoker="no";

-- for size 6
select count(*), sum(total_bill) as "total bill" ,max(total_bill) as "maximum bill", min(total_bill) as "minimun bill" from tips where size =6;

-- count the null value in size column
select count(*) from tips where size ="null";
select count(*) from tips where size is null;

-- count the non null value in time column
select count(*) from tips where time is not null;

create table products( 
product_id int primary key auto_increment,
product_name varchar(100) not null unique,
stock_quantity int unsigned,
unit_price decimal(10,2) check (unit_price >10.00),
category varchar(20) default "general");

insert into products(product_name,stock_quantity,unit_price,category)
values("laptop pro x",15,1200.00,"Electronics"),("Wireless Mouse",150,15.99,"Accessories");

insert into products(product_name,stock_quantity)
values('Basic Notebook',500);

select * from products;

update products set stock_quantity=stock_quantity+25 where product_name='laptop pro x';




-- Group by clause queries

-- 1.find the total records of each size
select size,count(*) from tips 
group by size;

-- 2.find the average total bill of gender 
select gender,avg(total_bill) "average bill" from tips group by gender;
select gender,round(avg(total_bill),2) "average bill" from tips group by gender;

-- 3.find the sum of total bill, average of total bill of gender
select gender,sum(total_bill) "total bill" ,avg(total_bill) "average bill"from tips  group by gender;
select gender,sum(total_bill) "total bill" ,round(avg(total_bill),2) "average bill" from tips  group by gender;

-- 4.find the sum of total bill, average of total bill of combination for gender and size
select size,gender,sum(total_bill) "total bill", avg(total_bill) "average bill" from tips group by size,gender
order by size;

select size,gender,sum(total_bill) "total bill", round(avg(total_bill),2) "average bill" from tips group by size,gender
order by size;

select size,gender,count(*) as total_records from tips 
group by size,gender
order by  size ASC,total_records desc;

-- 5. find the total records of size in(2,3,4) with respect to gender
select gender, count(*) "total records" from tips 
where size between 2 and 4
group by gender
order by gender;

select size,gender,count(*) as total_bill from tips
where size in (2,3,4)
group by size,gender
order by size ASC,gender desc;

-- 6.find min total bill, max total bill of day wise size 2
select day,min(total_bill) "minimum bill",max(total_bill) "maximum bill" from tips where size = 2 
group by day 
order by day;

select size,gender, count(*) as total_bill,avg(total_bill) as avg_bill from tips
where size in (2,3,4)
group by size, gender
having avg(total_bill) >20
order by size ASC, total_bill desc;


















