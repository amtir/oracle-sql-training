


-- select 

-- rename column : alter the table

-- column alias 
select employee_id as associate_id, first_name, email, hire_date, salary, department_id from employees; 

select employee_id associate_id, first_name, email, hire_date, salary, department_id from employees; 

-- Table alias 
select e.* from employees e;

-- rowid is memory location 
select rownum, rowid, e.*  from employees e;
/*
1	AAAbFmAAMAAAADMAAA	100	Steven	King	SKING	515.123.4567	17-JUN-03	AD_PRES	24000		
2	AAAbFmAAMAAAADMAAB	101	Neena	Neena	NKOCHHAR	515.123.4568	21-SEP-05	AD_VP	17000		100
3	AAAbFmAAMAAAADMAAC	102	Lex	De Haan	LDEHAAN	515.123.4569	13-JAN-01	AD_VP	17000		100
4	AAAbFmAAMAAAADMAAD	103	Alexander	Hunold	AHUNOLD	590.423.4567	03-JAN-06	IT_PROG	9000		102
*/


delete from EMPLOYEES 
where employee_id = 104; 


select employee_id, first_name, email, hire_date+1, salary * 12 annual_salary, department_id from employees;


-- column concatenation

select employee_id, first_name, last_name, concat(first_name , ' ', last_name) full_name, email, hire_date, salary, department_id from employees; 
-- ORA-00909: invalid number of arguments

select employee_id, first_name, last_name, concat(concat(first_name , ' '), last_name) full_name, email, hire_date, salary, department_id from employees; 

select employee_id, first_name, last_name, first_name || ' ' || last_name, email, hire_date, salary, department_id from employees; 

select * from employees where rownum <3 order by 1;

select distinct department_id, job_id from employees order by 1;
/*
10	AD_ASST
20	MK_MAN
20	MK_REP
30	PU_CLERK
30	PU_MAN
40	HR_REP
50	SH_CLERK
50	ST_CLERK
50	ST_MAN
60	IT_PROG
60	SA_REP
*/

select distinct department_id, job_id from employees
where department_id is not null and job_id is not null;

select count(*) from (
select distinct department_id, job_id from employees
where department_id is not null and job_id is not null);
-- 21


select * from employees where salary between 5000 and 7000; -- included 5000 and 7000

select * from employees where department_id in (30, 60, 90) and salary > 10000;


