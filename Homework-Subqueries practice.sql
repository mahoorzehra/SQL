drop table employee
drop table department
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

--Q1:Find the names of employees who work in the department named 'HR'.
select name from employee
where deptid=(
	select deptid from department
	where deptname='HR'
)

--Q2:Find the department name of the employee who receives the lowest salary in the company.
select deptname from department 
where deptid =(
	select deptid from employee 
	where salary=(
		select min(salary) from employee
		)
)

--Q3:Find employees whose salary is equal to the average salary of all employees.
select * from employee 
where salary = (
	select avg(salary) from employee
	)

--Q4:Find the youngest employee in each department.
select * from employee e
where age =(
	select min(age) from employee
	where deptid = e.deptid
	)

--Q5:Find employees whose age is equal to the maximum age of their respective departments.
select * from employee e
where age =(
	select max(age) from employee
	where deptid = e.deptid
	)

--Q6:Find employees whose salary is lower than the average salary of their respective departments.
select * from employee e
where salary <(
	select avg(salary) from employee
	where deptid = e.deptid
	)

--Q7:Find the employees who are older than the employee with the lowest salary.
select * from employee
where age >(
	select age from employee
	where salary = (
		select min(salary) from employee
		)
	)

--Q8:Find the names of employees who work in the same location as the department named 'IT'
select name from employee
where deptid=(
	select deptid from department 
	where deptlocation =(
		select deptlocation from department
		where deptname = 'IT' 
		)
	)

--Q9:Find the department name in which the highest-paid employee works.
select deptname from department
where deptid=(
	select deptid from employee
	where salary=(
		select max(salary) from employee
		)
	)

--Tricky:
--Q10:Find employees who belong to departments where their department's average salary is higher than the average salary of the entire company.
select * from employee e
where (
    select avg(salary) from employee
    where deptid = e.deptid
) > (
    select avg(salary) from employee
)

--Q11. Find employees whose salary is greater than the average salary of their department, but whose age is less than the average age of the entire company.
select * from employee e
where salary> (
	select avg(salary) from employee
	where deptid = e.deptid
	)
and age < (
	select avg(age) from employee
	)

--Q12. Find the department name in which the youngest employee works, but only if that employee's salary is greater than the company's average salary.
select deptname from department
where deptid = (
    select deptid from employee
    where age = (select min(age) from employee)
    and salary > (select avg(salary) from employee)
	)

--Q13. Find employees whose salary is greater than the average salary of employees who are older than the average age of their respective departments.
select * from employee e
where salary >(
	select avg(salary) from employee
	where age >(
		select avg(age) from employee
		where deptid = e.deptid
		)
	)

--Q14. Find employees whose age is greater than the average age of their department, but whose salary is lower than the company's average salary.
select * from employee e
where age > (
	select avg(age) from employee
	where deptid = e.deptid
	)
and salary < (select avg(salary) from employee)

--Q15. Find employees belonging to departments where the minimum salary is greater than the average salary of the entire company.
select * from employee e
where 
	(select min(salary) from employee
	 where deptid = e.deptid) 
	> (select avg(salary) from employee)

--Q16:Find employees whose salary is lower than the average salary of their department, but whose age is greater than the maximum age of the employees in the HR department.
select * from employee e
where salary < 
	(select avg(salary) from employee
	 where deptid = e.deptid
	)
and age > (
	select max(age) from employee
	where deptid = (
		select deptid from department
		where deptname = 'HR'
		)
	)

-- V V V IMP Concept:
--q17: To get a list of employees whose dept is 101, salary >30K  and age is > avg

/*select * from employee
where age > (
    select avg(age) from employee
    where salary > 30000
    and deptid = 101
)

This code will print a table which contains both: 
a) people earning < 30k 
b) people belonging to other depts 
Reason: we put a constraint on whose age we are taking into consideration to find avg 
NOT who gets printed. So, we found avg of people whose salary>30k and dept was 101 
We kept no condition other than > avg for what got printed.
*/

-- the correct code is:
select * from employee e
where age > (
    select avg(age) from employee
    where salary > 30000 and e.deptid = 101
)
--The inner query calculates an average using employees who satisfy BOTH conditions.

--or:
select * from employee 
where age > (select avg(age) from employee)
and deptid = 101
and salary > 30000


--Questions on e.:
--q1: List the employees who earn more than the average salary of their own department.
select * from employee e
where salary >(
	select avg(salary) from employee
	where deptid = e.deptid								-- here, e.deptid means the deptid of person sitting in the outer query
	)

--q2.List the employees who are the oldest in their own department.
select * from employee e
where age =(
	select max(age) from employee
	where deptid = e.deptid
	)

--q3.List the employees whose department has more than 9 employees. 
select * from employee e
where (
    select count(*) from employee
    where deptid = e.deptid
) > 9

--q4:List the employees who earn less than the average salary of their own department but are older than the average age of their own department.
select * from employee e
where salary <(
	select avg(salary) from employee
	where deptid = e.deptid)
and age >(
	select avg(age) from employee
	where deptid = e.deptid)

--q5:List the employees who earn more than the average salary of the employees younger than them
select * from employee e
where salary>(
	select avg(salary) from employee
	where age < e.age)

--q6:List the employees who are older than the average age of the employees who earn less than them.
select * from employee e
where age > (
	select avg(age) from employee
	where salary < e.salary)

--q7:List the employees for whom exactly 3 employees in the whole table earn more than them.
select * from employee e
where (
	select count(*) from employee
	where salary > e.salary) 
	= 3

--q8: List the employees who earn more than the average salary of all employees from other departments who are older than them.
select * from employee e
where salary >(
	select avg(salary) from employee
	where deptid != e.deptid
	and age > e.age)