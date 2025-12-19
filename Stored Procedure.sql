-- Stored Procedure
     -- multiple statements stored in a single parameter to execute multiple statements by using single parameter is acalled as stored procedure
     -- Syntax :- delimiter // create procedure procedure_name(parameters) begin # statements end // delimiter; 
     -- Calling the Stored Procedure Syntax :- call procedure_nmae(args);
     -- Uses :- Code reusability, Business logic codes/statements, Maintenance of code, Reducing the Network Traffic, Improves the Security
     -- Parameters :- they are 3 types
                   -- 1)IN Parameter :- storing the inputs
                   -- 2)OUT Parameter :- storing the outputs
                   -- 3)INOUT Parameter :- One Parameter acts as both in & out parameter
                   -- Syntax :- ([in/out/inout] parameter datatype default in parameter

use bank1;

select * from account;

-- Creating Stored Procedure for fetch data from table
delimiter //
create procedure get_custmor_details()
begin
    select * from account;
end //
delimiter ;

-- calling procedure
call get_custmor_details();

-- withdraw procedure
delimiter // 
create  procedure withdraw(
                           in account int,
                           withdraw_amount int)
begin
    start transaction;
    update account set amount = amount - withdraw_amount
    where account = account and amount >= withdraw_amount;
    if row_count() = 0 then
		rollback;
	else
        commit;
	end if;
end //
delimiter ;

-- calling withdraw procedure
call withdraw(123, 1000);
call get_custmor_details();
call withdraw(123, 2000);

SET SQL_SAFE_UPDATES = 0;

-- withdraw procedure
delimiter // 
create  procedure withdraw1(
							in account int,
							withdraw_amount int)
begin
    declare current_amount int default 0;
    start transaction;
    update account set amount = amount - withdraw_amount
    where account = account ;
    -- get current balance after transaction
    select amount into current_amount from account
    where account = account;
    if current_amount < 0 then
        rollback;
	else
        commit;
	end if;
end //
delimiter ;
  

-- even odd procedure
delimiter //
create procedure even_odd(in num int)
begin
   if num % 2 = 0 then
   select "even";
   else
   select "odd";
   end if;
end //
delimiter ;
call even_odd(7);

-- inout parameter
-- implementatio counter
delimiter //
create procedure counter(inout count int)
begin
   set count = count + 1;
end //
delimiter ;

-- calling counter procedure
set @count = 10;
call counter(@count);
select @count;

-- drop procedure procedure_name

   

