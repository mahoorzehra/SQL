/*Constraints:
1. Primary key: uniquely identifies each row in the table 
2. Not null: null values not allowed
3. Unique: doesn't allow repeated value
4. Default: sets default value in case it's not specified
5. Check: checks condition
6. Foriegn key: establishes relation between 2 tables
*/

drop table employee
create table employee
(
id int primary key,
name varchar(30) not null,
email varchar(40) unique,
address varchar(50) default 'SXR',
age int check (age>=18)
)

--Primary key:
insert into employee(id, name, email, address, age)
values(1, 'abc', 'abc@gmail.com', 'BLR', 41)
select * from employee

--Possible error in primary key:
--If you run above code again or create another row with id 1, it will show:Violation of PRIMARY KEY constraint. The duplicate key value is (1)

--Default value: (make sure to avoid writing address in insert line)
insert into employee(id, name, email, age)
values(2, 'Hania', 'hania@gmail.com', 23)
select * from employee

--Unique error: Violation of UNIQUE KEY constraint. The duplicate key value is (abc@gmail.com).
insert into employee(id, name, email, age)
values(3, 'Ubaid', 'abc@gmail.com', 32)
select * from employee

--Leaving a column like age will create null. 
insert into employee(id, name, email, address)
values(4, 'Zuha', 'z@gmail.com', 11)
select * from employee

--Error: leaving out name: Cannot insert the value NULL into column 'name', column does not allow nulls. 
insert into employee(id, email, address, age)
values(5, 'i@gmail.com', 'DXB', 26)
select * from employee

--Check: error: The INSERT statement conflicted with the CHECK constraint : age<18
insert into employee(id, name, email, address, age)
values(6,'faiz','f@gmail.com','BLR',11)
select * from employee

--null entered automatically in email and age:
insert into employee(id, name)
values(7,'wasiq')
select * from employee

--error if there are more columns in the INSERT statement than values specified in the VALUES clause.
insert into employee(id, name, email, age, address)
values(7,'wasiq')
select * from employee

--If you want to create a column that stores unique values and not null values (a column other than primary key)
alter table employee
add ph_number varchar(10)  not null unique
select * from employee

insert into employee(id, name, email, age, ph_number)
values(2, 'sania', 'sania@gmail.com', 23, 9999888777)
select * from employee

insert into employee(id, name, email, age, ph_number)
values(7, 'Zain', 'z@gmail.com', 25, 9876543210)
select * from employee

--foreign key:
drop table department
drop table employee

--Now we will create independent table department and dependent table employee
create table department
(
deptid int primary key,
deptname varchar(20),
deptlocation varchar(20)
)

create table employee
(
empid int primary key,
name varchar(30),
salary int,
age int,
deptId int,
foreign key(deptId) references department(deptid)
)

insert into department(deptid, deptname, deptlocation)
values(101, 'HR', 'SXR'),
	  (102, 'SALES', 'BLR'),
	  (103, 'IT', 'DEL')

insert into employee(empid, name, salary, age, deptId)
values
(1, 'Ayaan Khan', 35000, 24, 101),
(2, 'Zoya Ahmed', 45000, 27, 102),
(3, 'Faizan Mir', 55000, 29, 103),
(4, 'Hiba Rashid', 30000, 22, 101),
(5, 'Arman Malik', 60000, 32, 103),
(6, 'Sana Bhat', 40000, 26, 102),
(7, 'Danish Ahmad', 50000, 30, 103),
(8, 'Inaya Shah', 32000, 23, 101),
(9, 'Rehan Dar', 65000, 35, 103),
(10, 'Maira Hussain', 38000, 25, 102),
(11, 'Adil Wani', 42000, 28, 101),
(12, 'Mehak Noor', 48000, 27, 102),
(13, 'Sameer Khan', 70000, 38, 103),
(14, 'Areeba Qazi', 36000, 24, 101),
(15, 'Ibrahim Lone', 52000, 31, 102),
(16, 'Rahul Sharma', 45000, 29, 103),
(17, 'Priya Verma', 33000, 23, 101),
(18, 'Rohan Mehta', 58000, 34, 102),
(19, 'Ananya Gupta', 41000, 26, 103),
(20, 'Amit Kumar', 39000, 25, 101),
(21, 'Sahil Bhat', 62000, 33, 103),
(22, 'Nida Farooq', 47000, 28, 102),
(23, 'Umar Nazir', 35000, 24, 101),
(24, 'Aqib Mir', 75000, 40, 103),
(25, 'Kashif Ahmad', 44000, 27, 102),
(26, 'Riya Kapoor', 56000, 30, 103),
(27, 'Maryam Yousuf', 31000, 22, 101),
(28, 'Tariq Hussain', 68000, 36, 102),
(29, 'Aditi Singh', 49000, 28, 103),
(30, 'Bilal Sheikh', 53000, 32, 101);

select * from employee
select * from department

--Subqueries: A subquery in SQL is a query nested inside another SQL query, enclosed in parentheses.
-- To get 2nd highest salary:
select max(salary) from employee
where salary < (select max(salary) from employee)

-- To get less than avg salaries
select name, salary from employee
where salary < (select max(salary) from employee)

-- To get a list of people having same dept id as Ayaan Khan
select * from employee
where deptId =(
select deptId from employee
where name ='Ayaan Khan'
)

--3rd largest salary
select max(salary) as thirdlargestsalary from employee
where salary < (
 select max(salary) from employee
 where salary < (select max(salary) from employee)
 )

--find the employees whose salary is same as Ayaan Khan 
select * from employee
where salary = (
select salary from employee 
where name = 'Ayaan Khan'
)

--highest salary in each department
select * from employee e
where salary = (
select max(salary) from employee
where deptid = e.deptid
)