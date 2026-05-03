

-- Constraints 
-- PK, NOT NULL, CHECK, UNIQUEm FK, DEFAULT
-- Tables: all_constraints, all_cons_columns 

-- Composite key

-- Candidate Key: Minimal super Key , minimum set of attributes used to identify the record uniquely  (ID, Phone Number)

-- Prime attributes (cust_id, mobile_no) Selected as Primary Key 

-- Alternate Key or Secndary Key 
-- key that has been selected as Primary Key (Email_id, Phone_no) 

-- Super Key: Candidate Key + zero or more attributes (cust_id + email, or cust_id + dob + cust_name
-- A candidate Key is a minimal super key.


desc customer; 

desc city ;


create table city (
city_id number(4),
city_name varchar2(30)
);

insert into city values (10, 'Chennai');
insert into city values (20,'Pune');
insert into city values (30, 'Hyd');
insert into city values (40, 'Delhi');

alter table city add primary key (city_id);

select * from city; 

drop table customer ; 

select * from customer; 

create table customer7 
(
cust_id number(6) primary key,
cust_name varchar2(30) not null,
mobile_no number(10) unique check (length(mobile_no)=10),
age number(3) check (age>=18),
city_id number(4) references city(city_id) -- on delete cascade
);

insert into customer7 values (100000, 'John', 9090909090, 28,20);
insert into customer7 values (100001, 'Yokesh', 8090909090, 28,30);
insert into customer7 values (100002, 'Pavan', 7090909090, 42,10);
insert into customer7 values (100003, 'John', 6090909090, 37,30);
insert into customer7 values (100004, 'Asim', 5090909090, 23,40);

select * from customer7;


delete from city where city_id = 30; 
-- ORA-02292: integrity constraint (HR.SYS_C0026123) violated - child record found


select * from all_constraints where owner = 'HR' and table_name = 'CUSTOMER7';


select * from all_cons_columns where owner = 'HR' and table_name = 'CUSTOMER7';
-- HR	SYS_C0026123	CUSTOMER7	CITY_ID	1

alter table customer7
drop constraint SYS_C0026123;
-- Table CUSTOMER7 altered.

ALTER TABLE customer7 
add constraint city_fk
FOREIGN KEY (city_id)
REFERENCES city(city_id)
ON DELETE CASCADE;
-- Table CUSTOMER7 altered.

select * from customer7 where city_id=30;

delete from city where city_id = 30; 

select * from customer7 where city_id=30;


select * from country ;

desc country ; 


create table country2 
(
cust_country_code varchar2(2) primary key,
country_name varchar2(30)
);

insert into country2 values('IN', 'India');
insert into country2 values('IN', 'USA'); -- ORA-00001: unique constraint (HR.SYS_C0026129) violated
insert into coutry2 values('US', 'USA'); -- SQL Error: ORA-00942: table or view does not exist
insert into country2 values('US', 'USA'); 


-- Composite Key  --------------------------------------------------
create table customer8
(
cust_id number(6),
cust_name varchar2(30) not null, 
mobile_no number(10), 
age number(3) check (age>=18),
city_id number(4) references city(city_id),
primary key(cust_id, mobile_no)
);

insert into customer8 values (100000, 'John', 9090909090, 28,20);
insert into customer8 values (100000, 'Yokesh', 1890909091, 28,30);
insert into customer8 values (100000, 'Pavan', 7090909092, 42,10);
insert into customer8 values (100000, 'John', 6090909093, 37,30);
insert into customer8 values (100000, 'Asim', 5090909094, 23,40);

select * from customer8;

select * from city; 






