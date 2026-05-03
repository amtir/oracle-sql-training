

/*
UNION = Unique
UNION ALL = All rows

Use UNION → when you need distinct results
Use UNION ALL → when duplicates are allowed and performance matters
*/


-- Union : Combines results and removes duplicate rows
SELECT department_id FROM employees
UNION
SELECT department_id FROM departments;


-- Union ALL : Combines results and keeps duplicates 
SELECT department_id FROM employees
UNION ALL
SELECT department_id FROM departments;


select * from employees where mod(employee_id , 2) !=  0 ;


select * from employees
union 
select * from departments 

