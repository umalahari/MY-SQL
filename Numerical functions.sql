-- if(condition , true_expresion, false_expression)
create database market_items;
use market_items;

CREATE TABLE market1 (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    item_name VARCHAR(50) NOT NULL,
    price FLOAT NOT NULL,
    discount FLOAT DEFAULT 0
);

insert into market1 (item_name, price, discount) 
values ("eggs", 100, 5.25),
	   ("milk", 250, 10.00),
       ("fruits", 500, 5.00),
       ("cloths", 1000, 55.00),
       ("vegetables", 300, 70.5);


select * from market1;

-- seelct all records actual price(ie.discount)
select * ,price-abs(discount) as bill from market1; 

-- return all records price,value with 2 decimal places
SELECT *,ROUND(price, 2) AS price, round(discount) as discount FROM market1;

alter table  market1 add column discount_avaliable boolean;
select * from market1;

SELECT item_name,price,discount,CASE WHEN discount > 0 THEN 'Yes'ELSE 'No' END AS discount_available FROM market1;

insert into market1(item_name,price,discount) values ("chicken", 500,0),("apples", 150,0),("bananas", 25,0);

select item_name,price,discount ,round(price- (price *discount/100),2) as bill from market1;


