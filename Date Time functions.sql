-- Datetime functions:
     -- curtime()/ current_time() return current time
     -- curdate()/ current_date() return current date
     -- now() / current_time_stamp() returns date with time
-- Date and Time parts extrctions
-- date time difference
    -- timediff(time1,time2) returns difference between two times
    -- datediff(date1,date2) return difference between two dates
-- Date and time manipulation
     -- date_add(date,interval expr unit)
     -- date_sub(date,intervel expr unit)
     -- subdate(date1,date2)
     -- subtime(time1,time2)
     -- makedate(year,days) returns the current date with month and year
     -- maketime(hours,minutes,seconds) return into time format
     -- str_to_date(str,format) returns string into date format yyyy-mm-dd
     -- date_format(date,format)
use dql_database;
select * from employees;

-- return current time,date and timestamp
select curtime(),curdate(),now(); 
select current_time(),current_date(),current_timestamp();
 
-- return year,month,day from curent date
select year(curdate()),month(curdate()),day(curdate());

-- return hours ,minutes, seconds from current time
select hour(curtime()),minute(curtime()),second(curtime());

-- return hours,minutes,seconds from current timestamp
select hour(current_timestamp()),minute(current_timestamp()),second(current_timestamp());

-- return current quarter and week
select quarter(curdate()) as current_quarter,week(curdate(), 1) as current_week;

-- from employees tablehiredate format change to 10/12/2025
select hire_date,str_to_date(hire_date,'%d-%b-%Y') from employees;
select hire_date,date_format(str_to_date(hire_date,'%d-%b-%Y'),'%d/%m/%Y') from employees;

-- find total employees count related to day of hiredate
select day(str_to_date(hire_date, '%d-%b-%Y')), count(*) from employees group by day(str_to_date(hire_date, '%d-%b-%Y'));

-- return total_hire_month_salary as sum of slary as per the month
                 -- sort by total_hire_month_salary
select month(str_to_date(hire_date, '%d-%b-%Y')), sum(salary) as total_salary from employees group by month(str_to_date(hire_date, '%d-%b-%Y')); 


     
     