
-- indexes
-- B-Tree Index (default)
-- Bit Map index 
-- Cardinality = Number of Distinct Records / Total Number of Records
-- Employee_id, employee_email High Cardinality = 100/100= 1  =>> B-Tree 
-- Department_id, job_id  c=10/100=0.1 =>> Bit Map index 


select * from employees;

select * from all_indexes where owner = 'HR' and lower(table_name) = 'employees';

select * from employees where salary = 4000;

create index idx_empl_sal on employees(salary);

select * from ALL_IND_COLUMNS where lower(table_name) = 'employees';
/*
HR	EMP_SAL_IDX	HR	EMPLOYEES	SALARY	1	22	0	ASC	
HR	EMP_EMAIL_UK	HR	EMPLOYEES	EMAIL	1	25	25	ASC	
HR	EMP_EMP_ID_PK	HR	EMPLOYEES	EMPLOYEE_ID	1	22	0	ASC	
HR	EMP_DEPARTMENT_IX	HR	EMPLOYEES	DEPARTMENT_ID	1	22	0	ASC	
HR	EMP_JOB_IX	HR	EMPLOYEES	JOB_ID	1	10	10	ASC	
HR	EMP_MANAGER_IX	HR	EMPLOYEES	MANAGER_ID	1	22	0	ASC	
HR	EMP_NAME_IX	HR	EMPLOYEES	LAST_NAME	1	25	25	ASC	
HR	EMP_NAME_IX	HR	EMPLOYEES	FIRST_NAME	2	20	20	ASC	
*/

explain plan for
select * from employees where salary = 4000;

select * from table(dbms_xplan.display);
/*
Plan hash value: 1993007293
 
---------------------------------------------------------------------------------------------------
| Id  | Operation                           | Name        | Rows  | Bytes | Cost (%CPU)| Time     |
---------------------------------------------------------------------------------------------------
|   0 | SELECT STATEMENT                    |             |     1 |    69 |     2   (0)| 00:00:01 |
|   1 |  TABLE ACCESS BY INDEX ROWID BATCHED| EMPLOYEES   |     1 |    69 |     2   (0)| 00:00:01 |
|*  2 |   INDEX RANGE SCAN                  | EMP_SAL_IDX |     1 |       |     1   (0)| 00:00:01 |
---------------------------------------------------------------------------------------------------
 
Predicate Information (identified by operation id):
---------------------------------------------------
 
   2 - access("SALARY"=4000)
   */

