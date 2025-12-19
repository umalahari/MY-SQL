use bank1;
drop table accounts;

create table account(
account int not null,
username varchar(40),
amount decimal(10,2),
primary key(account)
);

insert into account(account, username, amount)
values(123, 'ravi', 7000),
	  (124, 'nithya', 6000),
      (125, 'siva', 5000);
      
-- withdraw 5000 from 123
update account set amount = amount - 5000 where account = 123;

select * from account;
update account set amount = amount +15000 where account = 123;

start transaction;
update account set amount = amount- 5000
where account = 123 and amount >= 5000;

select * from account;
rollback;
commit;
