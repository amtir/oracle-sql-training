
select * from employees ;

-- co-related sub query 
/*
 For every one record it execute the inner query 
Find employees having atleast one person reporting under him 

*/

-- non co-related sub query: 
select manager_id from employees  group by manager_id; 

-- the same as 
select distinct manager_id from employees ;

select * from employees 
    where employee_id in (
        select manager_id from employees group by manager_id
    );


--  co-related sub query: 
select * from employees a 
where 1 <= (
    select count(*) from employees b
        where b.manager_id = a.employee_id 
        );



select * from employees a 
    where 1 <= (
        select count(*) from employees b where b.manager_id = a.employee_id
    );


-- Exists  True or false  Test for the existence of the row in the subquery 
-- I f at least one row exists, it will return true 
-- terminate the processing of the subquery once the subquery returns the first row

select * from employees a 
    where exists (
        select count(*) from employees b where b.manager_id = a.employee_id 
    );

-- ! null is considered as true returning something ! 
//  but for 105 106 it is returning nothing } 
select * from employees e1 
    where exists (
        select null from employees e2
            where e2.manager_id = e1.employee_id
    );


select * from employees ;


-- Joins & Set operators 

-- SET Operators 
-- Same structured tables
/* 
Union       : Resultant: will remove duplicates 
Union ALL   : Resultant will not remove duplicates 
Intersect   : Common Record between tables
Minus       :  
*/

-- notice structure should be the samne, data-tyoe
-- union generate a set of results 
select id, name, age, salary  from customers
union 
select cust_id, cusst_name, age, null as salary  from customer3;




select * from customers;

select * from customer3;

-- union , union all, intersect, minus

-- Join  
-- inner join 




-- JOIN Operators






