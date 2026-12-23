--Stored Procedures:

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