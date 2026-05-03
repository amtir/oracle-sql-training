
-- Views Oracle SQL 

-- Normal Views (Simple & Complex)
-- Inline View 
-- Materialized View 


-- Normal Views (Simple)
create view employees_v as 
select employee_id, first_name, email, phone_number, salary, department_id 
from hr.employees 
where department_id in (30,60,90);


select * from employees_v;

insert into employees_v values (300, 'Akram', 'Akram@gmail.com', '9090909090', 25000,60);
-- ORA-01400: cannot insert NULL into ("HR"."EMPLOYEES"."LAST_NAME")

desc employees

create or replace view employees_v as 
select employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, department_id 
from hr.employees 
where department_id in (30,60,90);

insert into employees_v values (301, 'John', 'Tom', 'John.Tom@gmail.com', '9090909090', sysdate, 'SA_REP', 25000,60);
-- 1 row inserted.

select * from employees_v order by employee_id desc ;
-- 301	John	Tom	John.Tom@gmail.com	9090909090	31-MAR-26	SA_REP	25000	60

-- Inserted in tha bse table 
select * from employees; 
-- 301	John	Tom	John.Tom@gmail.com	9090909090	31-MAR-26	SA_REP	25000			60

insert into employees_v values (302, 'Jerry', 'Tom', 'Jerry.Tom@gmail.com', '9090909091', sysdate, 'SA_REP', 27000,70);
-- 1 row inserted.

select * from employees_v order by employee_id desc ;




-- READ ONLY  (Simple view , from one simple table)
create or replace view employees_v as 
select employee_id, first_name, last_name, email, phone_number, hire_date, job_id, salary, department_id 
from hr.employees 
where department_id in (30,60,90)
with read only; 

insert into employees_v values (303, 'Smith', 'Joe', 'Joe.Smith@gmail.com', '9090909092', sysdate, 'SA_REP', 28000,60);
-- SQL Error: ORA-42399: cannot perform a DML operation on a read-only view



-- View from View 
-- Complex view : view from more than one table
create or replace view employees_v2 as 
select ev.*, d.department_name from employees_v ev , departments d
where ev.department_id = 60
and  ev.department_id = d.department_id; 

select * from employees_v2;

-- To date Insert via a complex View, we need to use triggers. 


create or replace view emp_top_5_earners as
SELECT a.employee_id,
       a.first_name,
       a.email,
       a.phone_number,
       a.salary,
       a.department_id,
       d.department_name,
       a.rank
FROM (
    SELECT employee_id,
           first_name,
           email,
           phone_number,
           salary,
           department_id,
           RANK() OVER (ORDER BY salary DESC) "RANK"
    FROM employees
) a
INNER JOIN departments d
    ON a.department_id = d.department_id
WHERE a.rank <= 5
ORDER BY a.rank;


select * from EMP_TOP_5_EARNERS;


select * from EMP_TOP_5_EARNERS1; 
-- select * from EMP_TOP_5_EARNERS;

desc EMP_TOP_5_EARNERS;
/*
View EMP_TOP_5_EARNERS created.

Name            Null?    Type         
--------------- -------- ------------ 
EMPLOYEE_ID     NOT NULL NUMBER(6)    
FIRST_NAME               VARCHAR2(20) 
EMAIL           NOT NULL VARCHAR2(25) 
PHONE_NUMBER             VARCHAR2(20) 
SALARY                   NUMBER(8,2)  
DEPARTMENT_ID            NUMBER(4)    
DEPARTMENT_NAME NOT NULL VARCHAR2(30) 
RANK                     NUMBER       
*/


select * from all_views 
where owner = 'HR'
and view_name = 'EMP_TOP_5_EARNERS';


select rowid , employee_id from employees; 
/*
AAAbFmAAMAAAADMAAD	103
AAAbFmAAMAAAADMAAE	104
AAAbFmAAMAAAADMAAF	105
AAAbFmAAMAAAADMAAG	106
AAAbFmAAMAAAADMAAH	107
*/

select rowid , employee_id from employees_v2; 
/*
AAAbFmAAMAAAADMAAD	103
AAAbFmAAMAAAADMAAE	104
AAAbFmAAMAAAADMAAF	105
AAAbFmAAMAAAADMAAG	106
AAAbFmAAMAAAADMAAH	107
AAAbFmAAMAAAADNAAK	301
*/



create or replace force view  ... etc 
-- FORCE =>> Create the view anyway
-- You can create views before tables exist
-- Later create tables
-- Circular dependencies (View A depends on View B and View B depends on View A)

