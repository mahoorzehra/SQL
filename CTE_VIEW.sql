--CTE & VIEW: In SQL Server, a CTE (Common Table Expression) is a temporary named result set scoped to a single query, while a View is a permanent virtual table stored as a database object

--Example of CTE:
with comparewithnext as(
	select empid, name, deptid, salary,
	lead(salary,1) over (partition by deptid order by salary desc) next_sal
	from employee)
select * from comparewithnext						--encapsulation of whole query into this one word


--Examples of VIEW:
--1
create view secondlargestsalary as(
	select max(salary) as secondlargest from employee 
	where salary < (select max(salary) from employee)
	)
select * from secondlargestsalary

--2
create view aboveavgsalary as
select * from employee
where salary > (select avg(salary) from employee)
select * from aboveavgsalary

--3
create view highestpaidemp as
select * from employee e
where salary = (
    select max(salary)
    from employee 
    where e.deptid = deptid
)
select * from highestpaidemp