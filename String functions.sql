-- String functions
   -- Case Conversion
         -- UPPER(str)/UCASE(str)
         -- LOWER(str)/LCASE(str)
    -- White space removing
         -- TRIM(str)
         -- LTRIM(str) for left side space removing
         -- RTRIM(str) for removing white space on right side
	-- Padding string with patterns
         -- LPAD(string,length,pattern)
         -- RPAD(string,length,pattern)
	-- Index finding
       -- INSTR(string,sub_strinig)
       -- LOCATE(string,sub_strig,start_position)
       -- POSITION(sub_String IN string)
       -- SUNSTRIN_INDEX(string, sub_string)
    -- String Concatenation
       -- CONCAT(str1,str2,str3.....)
       -- CONCATE_WS(Seperator,srt1,str2,str3......) concate_ws means with seperator
    -- Sub string extraction
       -- SUBSTRING(string,start_position,length)
       -- LEFT(string,length)
       -- RIGHT(string,length)
	-- string manipulation functions
       -- ASCII(str) returns ascii value for first character of a string
       -- CHAR(str) returns character if we give ana ascii value
       -- ORD(str) return ascii value while we pass character
       -- LENGTH(str) return the length of string in terms of bytes
       -- CHAR_LENGTH(string)/CHARACTER_LENGTH(str) returns the total number of characters in the string
       -- REPLACE(string,old_sub_string,new_sub_string) replace the old_string with new_string in all places
       -- REVERSE(str) reverse the whole string
	-- String comparisiom
       -- STRCMP(str1,str2) 
use dql_database;
DESCRIBE employees;

select * from employees;
select phone_number from employees;

-- select empu_id and first_name and last_name as full_name
select concat(employee_id,first_name,last_name) as full_name from employees;
select employee_id,concat(first_name, ' ', last_name) as full_name from employees;

-- return all records full name as first_name first character folloewd
                -- by '. ' and lastname
select CONCAT(LEFT(first_name, 1), '. ', last_name) AS full_name FROM employees;

-- remove the '. ' in mobile mobile number
select replace(phone_number,'.','') as mobile_number from employees;

-- return all records if email id follows as first character in first name
      -- and last name sort by full name
select employee_id, concat(left(first_name,1),last_name) as full_name 
from employees 
where concat(left(first_name,1),last_name) = email;

-- returns all records empid,fullname,email id as email@gmail.com
select employee_id, concat(left(first_name,1),last_name) as full_name ,concat(email,'@gmail.com') as email from employees;

-- return top 5 records as per salary
select * from employees order by salary desc limit 5;

-- returns all records if length of fullname is more than 15 charcters
select employee_id,concat(first_name,' ',last_name) as full_name from employees where char_length(concat(left(first_name,1),last_name)) >  15;

-- return all records empid,
		-- email as(email + first 3 characters in mobile + @gmail.com)
        -- for department id are in 10,20,50,90
select employee_id,concat(first_name,' ',last_name) as full_name,concat(email,left(phone_number,3),'@gmail.com') as email, phone_number from employees where department_id in (10,20,50,90);
select employee_id,concat(first_name,' ',last_name) as full_name,concat(email,left(phone_number,3),'@gmail.com') as email,phone_number from employees where department_id in (10,20,50,90) order by email;
        
       
       
       
       
       
       
       
       
	