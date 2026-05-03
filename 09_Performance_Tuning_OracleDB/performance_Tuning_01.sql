

-- Performance Tuning in Oracle 
select * from employees;  -- To avoid  ==>>  Reduce Minimize the amount of data that must be scanned 
-- use specific column nave and where clause 

-- Add more indexes on the table

select * from employees where rownum <= 5;  -- limit the number of rows 



-- First describe the table 
desc employees; 

-- Explain Plan : Information 
-- A JOIN method for tables =>> Describe the joins methods used Which join methods are used ? 3 types 
-- Access method for each table =>> describe the access methods used . How it is accessing the the tables 
-- Data operations like fileter, sort, aggreagation.    What operations it is performing? Filter? sort? aggregation ? 



create table employees2 as select * from employees; 

select * from employees ;

desc employees;

select * from all_indexes where owner = 'HR' and lower(TABLE_NAME) = 'employees2';

explain plan for 
select * from employees2 where salary > 8000;   -- F10 Explain Plan 

select * from table(dbms_xplan.display);
/*
Plan hash value: 1445457117
 
-------------------------------------------------------------------------------
| Id  | Operation         | Name      | Rows  | Bytes | Cost (%CPU)| Time     |
-------------------------------------------------------------------------------
|   0 | SELECT STATEMENT  |           |    32 |  2208 |     3   (0)| 00:00:01 |
|*  1 |  TABLE ACCESS FULL| EMPLOYEES |    32 |  2208 |     3   (0)| 00:00:01 |
-------------------------------------------------------------------------------
 
Predicate Information (identified by operation id):
---------------------------------------------------
 
   1 - filter("SALARY">8000)
*/


-- Index creation  on the column you query the most 
create index emp2_sal_idx on employees2(salary); 

-- Clear this particular session
ALTER SESSION SET OPTIMIZER_MODE = FIRST_ROWs_10;
ALTER SESSION SET "_HASH_JOIN_ENABLED" = FALSE;
ALTER SESSION SET "_OPTIMIZER_SORTMERGE_JOIN_ENABLED" = FALSE;


explain plan for 
select * from employees2 where salary > 8000;   -- F10 Explain Plan 

select * from table(dbms_xplan.display);

/*
Plan hash value: 3181004888
 
----------------------------------------------------------------------------------------------------
| Id  | Operation                           | Name         | Rows  | Bytes | Cost (%CPU)| Time     |
----------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                    |              |     9 |   621 |     3   (0)| 00:00:01 |
|   1 |  TABLE ACCESS BY INDEX ROWID BATCHED| EMPLOYEES2   |     9 |   621 |     3   (0)| 00:00:01 |
|*  2 |   INDEX RANGE SCAN                  | EMP2_SAL_IDX |       |       |     1   (0)| 00:00:01 |
----------------------------------------------------------------------------------------------------
 
Predicate Information (identified by operation id):
---------------------------------------------------
 
   2 - access("SALARY">8000)
*/



select count(distinct salary)  from employees2 where salary > 8000; 

create table departments2 as select * from departments; 

select * from departments2;

explain plan for
select 
e.employee_id, e.first_name,
e.email, e.salary, d.department_name, d.location_id
from employees2 e, departments d 
where e.department_id = d.department_id;

select * from table(dbms_xplan.display);


create index emp_dep_idx on employees2(department_id);

create index emp_dept_idx on departments2(department_id);

