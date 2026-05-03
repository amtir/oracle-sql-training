


-- Sub-Queries in Oracle 

-- select       (select);
--   2              1
-- outer Query    inner Query 

-- select, update, insert, delete (select) ;


/*
1. Single row sub query
2. Multi row sub query
3. Multi row multi column subquery
4. Co-related sub query
*/


-- 1. Single Ro Sub Query  
-- Returning one 1 Row
-- select  (select);
-- operator =, != <>, >, <=, <, <=  for single row 

select max(salary) from employees;

select * from employees where salary = 24000;

select * from employees where salary = (
select max(salary) from employees
);

-- First person who joined the company 
select * from employees 
where hire_date = (
select min(hire_date) from employees); 
-- 102	Lex	De Haan	LDEHAAN	515.123.4569	13-JAN-01	AD_VP	17000		100	90


select * from employees 
where hire_date = (
select max(hire_date) from employees); 



select min(salary) from employees;

select * from employees 
where salary = (select min(salary) from employees);

-- 
select avg(salary) from employees;

select * from employees where salary >= (select avg(salary) from employees);

-- 
select job_id from employees where first_name = 'Stephen';

select * from employees 
where job_id = (select job_id from employees where first_name = 'Stephen');

select distinct job_id from employees where first_name = 'James' ; 

select job_id from employees where first_name = 'James' group by job_id ; 

select * from employees 
where job_id = (select distinct job_id from employees where first_name = 'James');



select distinct job_id from employees where first_name = 'Steven' ;  -- multi row
-- ST_CLERK
-- AD_PRES



-- Whose salary is more than the max salary of the job is 'Sales Manager'? 
select * from employees ;

select * from jobs;

select job_id from jobs where job_title = 'Sales Manager';

select * from employees where job_id = (select job_id from jobs where job_title = 'Sales Manager');

select max(salary) from employees where job_id = (select job_id from jobs where job_title = 'Sales Manager'); -- 14000

select * from employees 
where salary > (select max(salary) from employees where job_id = (select job_id from jobs where job_title = 'Sales Manager')); 


-- 
select sum(salary) from employees where job_id like '%CLERK%';


select job_id, sum(salary)
from employees group by job_id having sum(salary) >
(select sum(salary) from employees where job_id like '%CLERK%'); 



-- 2. Multi row Sub-Query 
-- IN, NOT IN, 
select department_id, max(salary) from employees group by department_id order by 2 desc ; 

select * from employees where salary = (
select max(salary) from employees group by department_id ); 
-- ORA-01427: single-row subquery returns more than one row

select * from employees where (department_id, salary) in (
select department_id, max(salary) from employees group by department_id );


-- not in 
select * from departments where department_id not in (
select distinct department_id from employees where department_id is not null
);


--  > ANY , < ANY , 

 select department_id from departments where department_name in ('Purchasing', 'IT', 'Executive');
-- 30
-- 60
-- 90

select *from employees where department_id > ANY 
( select department_id from departments where department_name in ('Purchasing', 'IT', 'Executive') )
order by department_id; 

select *from employees where department_id < ANY 
( select department_id from departments where department_name in ('Purchasing', 'IT', 'Executive') )
order by department_id; 

select distinct e2.* 
from employees e1 join employees e2
on e1.manager_id = e2.employee_id
where e1.first_name = 'Nancy'; 

select * from employees ;

-- classic self-join 
CREATE TABLE friends (
    name        VARCHAR2(30),
    friend_name VARCHAR2(30)
);

INSERT INTO friends VALUES ('sam',   'ram');
INSERT INTO friends VALUES ('sam',   'vamsi');
INSERT INTO friends VALUES ('vamsi', 'ram');
INSERT INTO friends VALUES ('vamsi', 'jhon');
INSERT INTO friends VALUES ('ram',   'vijay');
INSERT INTO friends VALUES ('ram',   'anand');

COMMIT;

-- 3. Self Join Query (Friend of Friend)
SELECT DISTINCT f1.name,
       f2.friend_name AS friend_of_friend
FROM friends f1
JOIN friends f2
  ON f1.friend_name = f2.name
WHERE f1.name = 'sam';



-- Co-Related Sub Query  
-- for every record one record it execute the inner query
-- Find employees having at least one person reporting under him

-- non co-related sub query: 
select * from employees where employee_id in (
select manager_id from employees group by manager_id
);


-- co-related sub query: 
select * from employees a where 1 <= (
select count(*) from employees b 
where b.manager_id=a.employee_id
);


