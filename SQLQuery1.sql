use ILSSQL
-- DDL commands
--create teable
Create table student
(
	Roll_no int,
	name varchar(30),
	class varchar(20)
)
select * from STUDENT

--alter table structure by adding and deleting column
alter table student
add address varchar(25)

alter table student 
drop column address

--DML commands 
-- Insert values:
select * from student
insert into student(Roll_no, name, class)
values(1,'Ayesha', '1st'),
(2,'Aliza','1st'),
(3,'Hania','3rd')
select * from student

--Update values:
update student
set class='3rd'
where Roll_no=1
select * from student

--To delete row:
delete from student
where Roll_no=1
select * from student

--Using DDL commands: Truncate and Drop:
truncate table student
select * from student

drop table student
select * from student

-- Creating new table:
create table employee
(
id int,
name varchar(30),
salary int,
dept varchar(30)
)
select * from employee

-- Inserting values:
insert into employee(id, name, salary, dept)
values(1,'Aliya',100,'Sales'),
(2,'Fariha',75,'Marketing'),
(3,'Faiz',100,'HR'),
(4,'Zain',85,'CS')
select * from employee

--Filter:
select * from employee
where salary=100

select * from employee
where salary <=80

select * from employee
where id=1

select name from employee

-- update:
update employee
set name = 'Faisal'
where id=3
select * from employee

--Transaction Control Language (TCL) is a subset of SQL commands used in SQL Server to manage database transactions and maintain data integrity. 
--COMMIT TRANSACTION (or COMMIT). Permanently saves all changes made since the transaction started. Once committed, the changes cannot be undone.
--ROLLBACK TRANSACTION (or ROLLBACK). Undoes all changes made within the current transaction and restores the database to its state before BEGIN TRANSACTION ran.

create table account
( accid int,
  holdername varchar(30),
  balance int
)

insert into account
values(1, 'Ayesha', 20000),
	  (2, 'Ahmad', 11000)

begin transaction 
begin try
update account 
	set balance = balance - 5000 where accid = 1
update account
	set balance = balance + 5000 where accid =2

commit
end try

begin catch
	rollback 
end catch

sp_helpindex employee
create nonclustered index idx_name
on employee(name)

drop index idx_name on employee