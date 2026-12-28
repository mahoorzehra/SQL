/*Stored Procedures: A stored procedure is a prepared group of SQL statements saved directly inside a database so you can 
reuse it repeatedly. Instead of sending long, repetitive queries from your application every time, you call the procedure
by name and pass any required parameters */

--To view
create procedure getalldetails
as
begin 
	select * from employee
end

getalldetails


--To find employee via id
create procedure getempbyid
@id int
as 
begin
	select * from employee
	where empid = @id
end

getempbyid @id = 10
getempbyid 10


--To find employee via name
create procedure getemployeebyname
@name varchar(30)
as
begin 
	select * from employee
	where name = @name 
end

getemployeebyname 'Hiba Rashid'


--To find employee via both name and id
alter procedure getemployeebyname
@id int,
@name varchar(30)
as
begin
	select * from employee
	where name = @name 
	and empid = @id
end
 
getemployeebyname 8, 'Inaya Shah'


--To insert new records into table 
create procedure insertdata
@id int,
@name varchar(30),
@salary int,
@age int,
@deptid int
as 
begin
insert into employee(empid, name, salary, age, deptid)
values(@id, @name, @salary, @age, @deptid)
end

insertdata 35, 'Areej', 65000, 41, 102

--Proof of update:
getalldetails


--System stored procedures:
sp_help 'employee'			-- Displays structural details (columns, data types, keys) about a database object.
sp_tables					-- Returns a list of database objects (tables and views) that you can query in the current environment
sp_rename 'employee', 'Employee2'	-- Renames a user-created object such as a table, column, or index.

	--Database system stored procedures
sp_helpdb					--displays info about database
sp_databases				--displays list of available database
sp_helpfile					--displays file operation of database
sp_renamedb 'ILSSQL', 'ILSDB'	--renames database

	--Table system stored procedures
sp_help							--displays all info about database object 
sp_tables						--list of tables and views
sp_columns 'employee'			--column names and related info
sp_helpindex 'employee'			--displays index of a table
sp_helpconstraint 'employee'	--displays constraints of a table
sp_depends 'employee'			--gives dependent objects like sps, views
sp_pkeys 'employee'				--shows primary key
sp_fkeys 'employee'				--shows foreign key

--Triggers: In SQL Server, a trigger is a special type of stored procedure that automatically runs (fires) when a specific event occurs in the database or on the server.
select * from employee

--To create message for create
create trigger inrt_trig
on employee
after insert 
as begin
print ('Your data is inserted successfully') 
end
--Check:
insert into employee(empid, name, salary, age, deptid)
values(36, 'Hania', 67000, 30, 101)

--To create a message for delete
create trigger del_trig
on employee
after delete 
as begin
print ('Your selected data is deleted successfully') 
end
--Check:
delete from employee
where empid = 36

--To change message of insert
alter trigger inrt_trig
on employee
after insert
as begin
print('You inserted this data successfully')
end

--To rename
sp_rename 'inrt_trig', 'insert_trigger'

update employee
set name = 'Madeeha'
where empid =36

--To drop trigger 
drop trigger insert_trigger