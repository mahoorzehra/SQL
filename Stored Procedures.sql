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