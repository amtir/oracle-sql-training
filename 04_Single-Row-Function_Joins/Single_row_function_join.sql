


-- round
-- ceil 
-- trunc 
-- mod

-- to_date 
-- sysdate 
-- last_day  , next_day 
-- months_between 

-- abs 
-- decode 

-- case 

select * from employees ; 

select employee_id, salary, commission_pct, 
case 
    when commission_pct is null then 0 
    else commission_pct 
end new_comm
from employees; 

-- Salary Status
select employee_id, salary,  
case 
    when salary < 5000 then 'Low salary'
    when salary >= 5000 and salary < 15000 then 'AVG Salary'
    else 'High Salary' 
end salary_status
from employees; 

select employee_id, salary,  
case 
    when salary < 5000 then 'Low salary'
    when salary >= 5000 and salary < 15000 then 'AVG Salary'
    else 'High Salary' 
end salary_status,
case 
    when salary < 5000 then salary * (1 + 0.3)
    when salary >= 5000 and salary < 15000 then  salary * (1 + 0.2)
    else  salary * (1 + 0.1)
end new_salary
from employees; 

-- count & case 
select count(case when salary < 5000 then 'Low salary' end) as low_salary_count,
        count ( case when salary >=5000 and salary < 15000 then 'AVG salary' end) as avg_salary_count,
        count ( case when salary >= 15000 then 'High salary' end ) as high_salary_count
from employees;


select sysdate from dual ;   -- 01-MAR-26

select current_date from dual ;   -- 01-MAR-26

select (trunc(sysdate , 'MONTH' )- 1) from dual ;  -- 28-FEB-26

select NEXT_DAY( (trunc(sysdate , 'MONTH' )- 1), 'SATURDAY') from dual ;  -- 07-MAR-26  this month first saturday 

select NEXT_DAY( NEXT_DAY( (trunc(sysdate , 'MONTH' )- 1), 'SATURDAY') , 'SATURDAY') from dual ; -- 14-MAR-26


-- joins : most used joins are inner join and left outer join. 
-- inner join : common records between both tbales 
-- Left outer join 
-- Right outer join 
-- Full outer join 

-- 2 methods to write join query : 
-- 1. Implicit method 
-- 2. ANSI Method  (this query could be used in any other database)

--- Implicit methods 
select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id = co.country_id; -- join condition 

select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id = co.country_id  -- join condition 
and co.country_name = 'INDIA';      -- filter condition

-- Left outer join
select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id = co.country_id(+); -- left outer join condition 


-- right outer join
select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id(+) = co.country_id; -- right outer join condition 

-- full oute join
-- Left outer join
select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id = co.country_id(+) -- left outer join condition 
union
-- right outer join
select c.cust_id, c.mob_no, c.email, c.country_id, co.country_name
from customerr c , country co
where c.country_id(+) = co.country_id; -- right outer join condition 

-- ANSI method 

-- ANSI method 
-- simple inner join : 7 rows   
select c.cust_id, c.cust_name, c.mob_no, c.email, c.country_id, co.country_name
from customerr c 
join country co
on c.country_id = co.country_id;

-- left outer join: 8 1004	Sree	8989898993	Sree@gmail.com	205	
select c.cust_id, c.cust_name, c.mob_no, c.email, c.country_id, co.country_name
from customerr c 
left join country co
on c.country_id = co.country_id;

-- right outer join : 8 					CHINA
select c.cust_id, c.cust_name, c.mob_no, c.email, c.country_id, co.country_name
from customerr c 
right join country co
on c.country_id = co.country_id;


-- Customer from INDIA
select c.cust_id, c.cust_name, c.mob_no, c.email, c.country_id, co.country_name
from customerr c 
join country co
on c.country_id = co.country_id  -- join condition 
where co.country_name = 'INDIA'; -- filter condition 


select co.country_name,
       count(*) as total_customers
from customerr c
join country co
on c.country_id = co.country_id
group by co.country_name;




create table country
(
    country_id   number(3) primary key,
    country_name varchar2(50)
);

insert into country values (200, 'INDIA');
insert into country values (201, 'CHINA');
insert into country values (202, 'USA');
insert into country values (203, 'SINGAPORE');
insert into country values (204, 'UK');

commit;

select * from country; 


create table customerr 
(
cust_id number, 
cust_name varchar2(50),
mob_no number(10),
email varchar2(50),
country_id number(3)
);

insert into customerr (cust_id, cust_name, mob_no, email, country_id) 
values (1000, 'Kannan', 8989898989, 'kannan@gmail.com', 200);

insert into customerr (cust_id, cust_name, mob_no, email, country_id) 
values (1001, 'Arun', 8989898990, 'arun@gmail.com', 204);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1002, 'Karthik', 8989898991, 'Karthik@gmail.com', 202);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1003, 'Shankar', 8989898992, 'shankar@gmail.com', 203);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1004, 'Sree', 8989898993, 'Sree@gmail.com', 205);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1005, 'Babu', 8989898994, 'Babu@gmail.com', 200);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1006, 'Radha', 8989898995, 'Radha@gmail.com', 202);

Insert into customerr (CUST_ID, CUST_NAME, MOB_NO, EMAIL, COUNTRY_ID)
values (1007, 'Senthil', 8989898996, 'Senthil@gmail.com', 200);


commit;

-- ------------------------------------------


select * from employees ;

select * from departments;

-- implicit join 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id
from employees e, departments d
where e.department_id = d.department_id  -- join condition 
and d.department_name = 'Purchasing';     -- filter condition 


-- implicit left outer join 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id
from employees e, departments d
where e.department_id = d.department_id(+) ; -- join condition 

-- implicit right outer join 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id
from employees e, departments d
where e.department_id(+) = d.department_id  -- join condition 
and e.employee_id is null; 

-- 3 tables  
-- implicit join 
select * from locations ;

select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id, l.street_Address, 
l.postal_code, l.city, l.country_id
from employees e, departments d, locations l 
where e.department_id = d.department_id 
and d.location_id = l.location_id
AND L.CITY = 'Oxford'


-- ansi 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id
from employees e
inner join departments d
on e.department_id = d.department_id  -- join condition 
and d.department_name = 'Purchasing' ;    -- filter condition 

-- ANSI left join 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id
from employees e
left join departments d
on e.department_id = d.department_id;  -- join condition 

-- ANSI 3 tables 
select 
e.employee_id, e.first_name, e.phone_number, e.salary, e.department_id, d.department_name, d.location_id, l.street_Address, 
l.postal_code, l.city, l.country_id
from employees e join departments d
on e.department_id = d.department_id 
join  locations l 
on d.location_id = l.location_id 
where  L.CITY = 'Oxford'

join 
on 
join
on
join
on
where 



-- implicit join 
select
    e.employee_id,
    e.first_name,
    e.job_id,
    e.salary,
    case 
        when e.salary > 10000 then 'High salary'
        else 'Low Salary'
    end salary_status,
    e.department_id,
    d.department_name,
    d.location_id,
    l.country_id,
    c.country_name,
    j.job_title
from employees e,
     (select department_id, department_name, location_id 
      from departments) d,
     locations l,
     countries c,
     jobs j
where e.department_id = d.department_id
and d.location_id = l.location_id
and l.country_id = c.country_id
and e.job_id = j.job_id
and l.country_id in ('UK', 'CA')
and e.job_id = 'SA_REP';


-- ANSI join 
select
    e.employee_id,
    e.first_name,
    e.job_id,
    e.salary,
    case 
        when e.salary > 10000 then 'High salary'
        else 'Low Salary'
    end salary_status,
    e.department_id,
    d.department_name,
    d.location_id,
    l.country_id,
    c.country_name,
    j.job_title
from employees e
join (select department_id, department_name, location_id 
      from departments) d
on  e.department_id = d.department_id
join locations l
on d.location_id = l.location_id
join  countries c
on l.country_id = c.country_id
join jobs j
on e.job_id = j.job_id
where  l.country_id in ('UK', 'CA')
and e.job_id = 'SA_REP';
