

-- Aggreagate functions & subqueries 


-- Aggregate functions: 
-- min(), max(), sum(), count() 


select * from employees 
where department_id = 60; 

select  max(salary), avg(salary), min(salary) , sum(salary) from employees 
where department_id = 60;


select  count(salary)  from employees 
where department_id = 60;


create table students (
stud_id  number(6),
stud_name varchar2(50),
year_of_study number(1),
maths number(3),
physics number(3),
chemistry number(3),
biology number(3)
);


drop table students ;

insert into students values (1001, 'Alice', 1, 85, 78, 88, 90);
INSERT INTO students VALUES (1002, 'Bob',     2, 72, 69, 75, 80);
INSERT INTO students VALUES (1003, 'Charlie', 3, 90, 92, 89, 94);
INSERT INTO students VALUES (1004, 'Diana',   1, 60, 65, 70, 68);
INSERT INTO students VALUES (1005, 'Ethan',   2, 88, 84, 91, 87);


select * from students;

select stud_id, stud_name, (MATHS + PHYSICS + nvl(CHEMISTRY,0) + BIOLOGY) Total_Marks, (MATHS + PHYSICS + nvl(CHEMISTRY,0) + BIOLOGY)/4 AVG_Marks from STUDENTS;

select max(maths), max(physics), min(maths), sum(maths), round(avg(maths),2), count(maths) from students; 

select min(maths) from students; -- rank(), sub queries to get the name of the person 

select year_of_study, count(maths), min(maths) from students group by year_of_study; 

select count(maths) from students ;   -- 7 

select count(chemistry) from students ; -- 6 + 1 NULL


-- Employees 

select min(salary), max(salary), round(avg(salary),2) , count(salary), sum(salary) from employees; 


select department_id, job_id, sum(salary) from employees group by department_id, job_id  order by 1; 

select department_id, job_id, sum(salary) from employees group by department_id, job_id  
having sum(salary) < 20000
order by 1;

select department_id, sum(salary) from employees where department_id is not null
group by department_id
having sum(salary) < 20000
order by 1;

select * from departments; 

select e.department_id,d.department_name,sum(e.salary) 
from employees e inner join departments d
on e.department_id = d.department_id
where e.department_id is not null
group by e.department_id, d.department_name
having sum(e.salary) < 20000
order by 1;

-- Order to follow 
/*
from 
where 
group by 
having
order by 
*/


-- will it work 
select min(first_name), max(first_name), count(first_name) from employees;  -- ascii value 


select min(hire_date), max(hire_date) from employees; 

create table employee (
emp_id number,
emp_name varchar2(30),
dob date,
salary number, 
skillset varchar2(30),
city_name varchar2(30),
country varchar2(30)
);

select * from employees; 


INSERT INTO employee VALUES (1000,'Neena',DATE '2016-10-02',30000,'Java','Hydrabad','India');
INSERT INTO employee VALUES (1001,'Lex',DATE '2016-11-08',12008,'.net','Bagaluru','India');
INSERT INTO employee VALUES (1002,'Alexander',DATE '2017-03-23',9000,'Python','Pune','India');
INSERT INTO employee VALUES (1003,'Bruce',DATE '2017-11-17',8200,'Informat','Hydrabad','India');
INSERT INTO employee VALUES (1004,'David',DATE '2014-06-09',7700,'Oracle','Pune','India');
INSERT INTO employee VALUES (1005,'Valli',DATE '2016-12-17',35000,'Java','Chennai','India');
INSERT INTO employee VALUES (1006,'Diana',DATE '2014-09-23',6900,'R','Hydrabad','India');
INSERT INTO employee VALUES (1007,'Nancy',DATE '2017-10-22',11000,'Bigdata','Chennai','India');
INSERT INTO employee VALUES (1008,'Daniel',DATE '2015-03-16',3100,'Tableau','Hydrabad','India');
INSERT INTO employee VALUES (1009,'Laura',DATE '2016-02-02',2900,'Qlikview','Bagaluru','India');
INSERT INTO employee VALUES (1010,'Mozhe',DATE '2016-10-04',2800,'Testing','Chennai','India');
INSERT INTO employee VALUES (1011,'James',DATE '2017-01-16',2600,'Java','Indiana','USA');
INSERT INTO employee VALUES (1012,'TJ',DATE '2016-03-01',2500,'.net','New York','USA');
INSERT INTO employee VALUES (1013,'Jason',DATE '2016-04-16',8000,'.net','Washington','USA');
INSERT INTO employee VALUES (1014,'Michael',DATE '2015-12-24',8200,'Java','Delaware','USA');
INSERT INTO employee VALUES (1015,'Ki',DATE '2014-12-14',7900,'R','California','USA');
INSERT INTO employee VALUES (1016,'Hazel',DATE '2015-11-08',6500,'Bigdata','New York','USA');
INSERT INTO employee VALUES (1017,'Renske',DATE '2014-11-04',5800,'Tableau','New York','USA');
INSERT INTO employee VALUES (1018,'Stephen',DATE '2015-04-28',3200,'Qlikview','New York','USA');
INSERT INTO employee VALUES (1019,'John',DATE '2017-10-13',2700,'Testing','Georgia','USA');
INSERT INTO employee VALUES (1020,'Joshua Peter',DATE '2017-06-17',2400,'Informat','Virginia','USA');
INSERT INTO employee VALUES (1021,'Trenna',DATE '2016-10-21',2200,'Oracle','Rhode Island','USA');
INSERT INTO employee VALUES (1022,'Curtis',DATE '2015-03-19',3300,'Java','Michigan','USA');
INSERT INTO employee VALUES (1023,'Randall',DATE '2016-11-26',2800,'R','New York','USA');
INSERT INTO employee VALUES (1024,'Peter',DATE '2017-08-21',2500,'Bigdata','New Jersey','USA');
INSERT INTO employee VALUES (1025,'John',DATE '2017-03-31',2100,'Java','New Jersey','USA');

-- Questions 
select * from employee;

-- Total number of employees : 26 
select count(*) from employee; 

select city_name, count(*)  from employee group by city_name order by 1;

select country, count(*) from employee group by country order by 1;
-- India	11
-- USA	15

-- Group by country and then city
select country, city_name, count(*) from employee group by country, city_name order by 1;
-- India	Bagaluru	2
-- India	Chennai	3
-- India	Hydrabad	4
-- India	Pune	2


select country, count(*) from employee where country = 'India' group by country;
-- India	11

select count(*) from employee where country = 'India';
-- 11

select country, city_name, count(*) c  from employee where country = 'India' 
group by country, city_name 
having count(*) >3;
-- having c >3


-- youngest person ? RANK, Sub-Queries
select max(DOB) from employee; 

select * from employee where dob = (select max(DOB) from employee);
-- 1003	Bruce	17-NOV-17	8200	Informat	Hydrabad	India

select max(count(*)) from employee group by skillset; -- 6


select skillset, count(*) from employee where rownum = 1 group by skillset  order by 2 desc ;
-- Java	1

-- In which skill-set, do we have the highest number of employees? 
select skillset, count(*) from employee group by skillset
having count(*) = (select max(count(*)) from employee group by skillset);
--order by 2 desc;

-- Same name ? 
select emp_name , count(*) from employee 
group by emp_name
having count(*) >=2 
order by 2 desc;



-- Duplicate record ? 
select emp_id , count(*) from employee 
group by emp_id
having count(*) >=2 
order by 2 desc;
-- No duplicate


select count(*) from employees; -- 110

select count(manager_id) from employees; -- 106

select count(*) from employees where manager_id is null; -- 4 


select nullif(12,12) from dual;  -- null 

select nullif(12,13) from dual;  -- 12

select employee_id, first_name , last_name from employees where first_name = last_name;
-- 101	Neena	Neena

select employee_id, first_name , last_name from employees where nullif(first_name,last_name) is null;
-- 101	Neena	Neena

