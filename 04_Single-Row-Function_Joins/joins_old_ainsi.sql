
-- Joins : Old Oracle & Ainsi Join

--  Inner join 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
INNER JOIN departments d
ON e.department_id = d.department_id;


-- Left join 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;


-- right join
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;


-- Outer Join -->  Returns everything from both tables.
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;



-- Cross Join --> Produces Cartesian product (every employee × every department)
SELECT e.first_name,
       d.department_name
FROM employees e
CROSS JOIN departments d;



-- Old Oracle Syntax 

-- Inner join : Old Syntax 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e, departments d
WHERE e.department_id = d.department_id;


-- Left outer join : Old Syntax 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e, departments d
WHERE e.department_id = d.department_id(+);
-- (+) on d side → means: “Keep all rows from employees”

-- Modern ANSI Syntax 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
LEFT JOIN departments d
ON e.department_id = d.department_id;


-- Right Outer join : Old Syntax 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e, departments d
WHERE e.department_id(+) = d.department_id;

-- Modern ANSI Syntax
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
RIGHT JOIN departments d
ON e.department_id = d.department_id;


-- Fill Outer join : old Syntax
-- Not possible directly with old (+) syntax. 
SELECT  e.employee_id,
       e.first_name,
       d.department_name
FROM employees e, departments d
WHERE e.department_id = d.department_id(+)
UNION
SELECT  e.employee_id,
       e.first_name,
       d.department_name
FROM employees e, departments d
WHERE e.department_id(+) = d.department_id;

-- Modern Syntax 
SELECT e.employee_id,
       e.first_name,
       d.department_name
FROM employees e
FULL OUTER JOIN departments d
ON e.department_id = d.department_id;



-- Cross Join : Old Style  
-- Cartesian product
SELECT *
FROM employees e, departments d;

-- Modern Style
SELECT *
FROM employees e
CROSS JOIN departments d;


