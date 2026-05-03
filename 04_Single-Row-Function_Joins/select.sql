

select * from employees;

select distinct department_id, job_id  from employees; 

select count(*) from (
select distinct department_id , job_id from employees); 

select * from employees where salary > 5000 and salary < 7000;   -- 11

select * from employees where salary >= 5000 and salary <= 7000;   -- 14 

select * from employees where salary between  5000 and 7000;    -- 14

select * from employees where salary not between  5000 and 7000;    -- 93

select * from employees where department_id = 30; 

select * from employees where department_id in (30,60,90) and salary > 10000;


select rownum, rowid, employee_id, first_name from employees;

-- null means empty   and 0 is a numeric value ! 
select * from employees where commission_pct is not null ; 


select count(*) from employees ;  -- 108 

select count ( commission_pct) from employees;  -- 35 

select count ( commission_pct) from employees where commission_pct is null;  -- 0 

select count(234) from employees ;  -- 108

select count ( 1 ) from employees where commission_pct is null;   -- 73 

select count ( 1 ) from employees where commission_pct is not null;   -- 35 

select employee_id, hire_date, to_char(hire_date,'dd-mm-yyyy')  from employees; 

select employee_id, hire_date, to_char(hire_date,'dd-mon-yyyy')  from employees; 

select employee_id, hire_date, to_char(hire_date,'dd-Mon-yyyy')  from employees; 

select employee_id, hire_date, to_char(hire_date,'dd-Month-yyyy')  from employees; 

select employee_id, hire_date, to_char(hire_date,'dd-Month-yyyy hh:mm:ss')  from employees;

select employee_id, hire_date, to_char(hire_date,'dd-Month-yyyy hh24:mm:ss')  from employees;

select employee_id, hire_date, to_char(hire_date,'dd-Month-yyyy hh12:mm:ss')  from employees;

select employee_id, hire_date, to_char(hire_date+1,'dd-Month-yyyy hh12:mm:ss')  from employees;

select employee_id, hire_date, to_char(hire_date,'ddmmyyyy')+1  from employees;

select employee_id, hire_date+10, to_number(to_char(hire_date,'ddmmyyyy'))+10  from employees;

select * from employees where to_char(hire_date, 'yyyy') = '2005';

select * from employees where  extract(year from hire_date)=2005;

select * from employees where to_char(hire_date , 'mmyyyy') between '092005' and '092006';

select * from employees where to_char(hire_date, 'mmyyyy') = '032005';

select * from employees where to_char(hire_date, 'FMDay')='Monday';   -- FM for ForMat Day 

select * from employees where to_char(hire_date, 'D')='2'; -- 2 is Monday , 1 Sunday

-- dual dummy table 
select * from dual ;

select 1 from dual ; 

select 'hello'  helloo from dual ;

select sysdate from dual ;  -- system date : 25-FEB-26

select to_char(sysdate, 'dd-mm-yyyy') from dual ; 

select current_date from dual ; 

select systimestamp from employees; -- 25-FEB-26 10.24.26.709000000 PM +01:00

select trunc(systimestamp) from dual ; -- 25-FEB-26


-- Pattern matching

select * from employees where first_name like 'A%';

select * from employees where first_name like 'a%';  -- case sensitive

select * from employees where lower(first_name) like 'a%';

select * from employees where upper(first_name) like 'J%';

select * from employees where first_name like '%s';

select * from employees where first_name like '%an%';

select * from employees where first_name like 'A%n';

select * from employees where first_name like '_______';   --   _ any character 7 characters   length = 7 

select * from employees where length(first_name) = 7; 

select * from employees where first_name like '_a______'; 

select * from employees where first_name like '_a_t___'; 

select * from employees where first_name like 'A%' and salary like '%200';


-- Sorting Order by asc ¦  desc 

select * from employees; 

select ascii('A') from dual; 

select ascii('a'), ascii(' ')  from dual; 

select * from employees order by first_name asc ;

select * from employees order by first_name desc ;

select * from employees order by salary asc ;

select * from employees order by salary desc ;

select * from employees order by 8 desc ;  -- order by 8 column

select * from employees order by salary desc, hire_date  ;



-- Single Row functions in Oracle 

select employee_id, first_name, upper(first_name), lower(first_name), initcap(first_name), length(first_name), reverse(first_name) 
    from employees; 

select * from employees where first_name = 'John';

select * from employees where first_name = 'john';
    
select * from employees where lower(first_name) = 'john';

select * from employees where upper(first_name) = 'JOHN';

select * from all_constraints where lower(owner) = 'hr' and lower(table_name)='employees';

select * from all_constraints where upper(owner) = 'HR' and upper(table_name)='EMPLOYEES'; -- Case Sensitive 


-- Sub-String  Substr  with 2 or 3 arguments 
-- substr(string , from_position, number_of_char); 3 arguments
-- substr(string, from_position); 2 arguments

select substr('Welcome to India!', 12,5) from dual;

select substr('Welcome to India!', 12) from dual; 

select substr('Welcome to India!', -8) from dual;

select substr('Welcome to India!', -8,5) from dual;

select job_id, substr(job_id,1,4) from employees;


-- Instr in string: return the position of the character 

select INSTR('CORPORATE FLOOR', 'R') from dual; 

select instr('corporate floor', '@') from dual ;

select instr('corporate floor', 'or', 3) from dual; -- first occurence starting from the 3 third character 

select instr('corporate floor', 'or', 3,1) from dual; -- the same : first occurence starting from the 3 third character 

select instr('corporate floor', 'or', 3,2) from dual; -- the second occurence starting from the 3 third character 


select instr('john.doe@yahoo.com','@') from dual;
-- Extract username from email
select substr('john.doe@yahoo.com',
              1,
              instr('john.doe@yahoo.com','@') - 1)
from dual;

-- Extract domain from email
select substr('john.doe@yahoo.com',
              instr('john.doe@yahoo.com','@') + 1)
from dual;


-- Extract first word from a sentence
select substr('DATABASE ADMINISTRATOR ROLE',
              1,
              instr('DATABASE ADMINISTRATOR ROLE',' ') - 1)
from dual;


-- Extract last word from a sentence
select substr('DATABASE ADMINISTRATOR ROLE',
              instr('DATABASE ADMINISTRATOR ROLE',' ',1,2) + 1)
from dual;

-- Find position of second space
select instr('DATABASE ADMINISTRATOR ROLE',' ',1,2)
from dual;

-- Extract middle word (second word)
select substr('DATABASE ADMINISTRATOR ROLE',
              instr('DATABASE ADMINISTRATOR ROLE',' ') + 1,
              instr('DATABASE ADMINISTRATOR ROLE',' ',1,2)
              - instr('DATABASE ADMINISTRATOR ROLE',' ') - 1)
from dual;

-- Extract file name without extension
select substr('report_final.pdf',
              1,
              instr('report_final.pdf','.') - 1)
from dual;

-- Extract file extension
select substr('report_final.pdf',
              instr('report_final.pdf','.') + 1)
from dual;

-- Extract area code from phone number
select substr('987-654-3210',
              1,
              instr('987-654-3210','-') - 1)
from dual;

-- Extract everything after second dash
select substr('987-654-3210',
              instr('987-654-3210','-',1,2) + 1)
from dual;


select department_id, department_name , location_id from departments; 

select department_id || '~' || department_name || '~' || location_id from departments; 

 
select substr( 
    '10~Administration~1700',
    instr('10~Administration~1700', '~')+1, 
    instr('10~Administration~1700', '~', 1, 2 ) - (instr('10~Administration~1700', '~') +1)
) from dual; 



-- LPAD, RPAD, LTRIM, and RTRIM 

select LPAD('WELCOME', 15, '*') from dual; -- up to 15 characters 

select RPAD('WELCOME',15, '*') from dual;

select  LPAD(RPAD('WELCOME',15, '*'), 30-length('WELCOME'), '*') from dual;

select salary , LPAD(salary, 15, 0) from employees;

select RPAD('WELCOME', 100, '-*-') from dual; 

-- LTRIM, RTRIM
select LTRIM('     Welcome     ') a  from dual; 

select RTRIM('     Welcome     ') a from dual; 

select TRIM('     Welco me     ') a from dual;

select ltrim('00000000001001234500000', '0') a  from dual;

select ltrim('00000000001001234500000', '012') a  from dual;  -- either 0, 1 or 2 will be trimmed

select rtrim(ltrim('00000000001001234500000', '012'),'021') a  from dual;  -- either 0, 1 or 2 will be trimmed 

-- REPLACE
select REPLACE('JACK and JUE', 'J','BL') from dual;

select job_id, replace(job_id, 'ST_', 'XYZ')  from employees ;

select phone_number, '+91-' || replace(phone_number,'.',null) from employees ;


-- TRANSLATE

-- A -> W ,  B -> X, C -> Y , D -> Z, E --> null,  F --> nul 
select translate ('WELCOME TO CHENNAI', 'ABCDEF', 'WXYZ') from dual; 


-- Dealing with Null values 
-- Any arithmetic operations on null values results null
-- value * + -  null ==> null 
-- 4 Functions 
-- NVL : 2 arg 
-- NVL2 : 3 arg 
-- Nullif : 2 arg
-- Coalesce: n arg

select  89+98 from dual; 

select  89+98+null from dual; 

select  89+98-null from dual; 

select  89+98*null from dual; 

select  89+98/null from dual; 

select * from employees ;

select NVL(5,6) from dual ;  --  =>  5 

select NVL(null, 6) from dual ;  --  => 6 

select salary , commission_pct, NVL(commission_pct, 0) from employees ;

select employee_id , salary, commission_pct, salary * (1 +  commission_pct) from employees ;

select employee_id , salary, nvl(commission_pct,0), salary * (1 +  nvl(commission_pct,0)) from employees ;

-- NVL2 
select nvl2(5,6,9) from dual; -- 5 is not null => 6

select nvl2(null, 6, 9 ) from dual; -- null => 9


-- nullif ( arg1, arg2) 
-- if arg1 = arg2  => null
-- if arg1 != arg2 => arg1
select nullif(5,8) from dual;   -- => 5 

select nullif(8,8) from dual;   -- => null

select first_name, last_name from employees where first_name = last_name; 

select first_name, last_name from employees where nullif(first_name, last_name) is null;


-- coalesce(arg1, arg2, arg3, ... ..argn)
-- It will return first not null value

select commission_pct, manager_id, department_id, 
coalesce(commission_pct, manager_id, department_id,0) from employees; 

select coalesce(null, null, null) from dual; -- => null 


