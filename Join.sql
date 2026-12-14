use ILSSQL
select * from employee
select * from department

--Q. I want the list of employees and their dept location
select e.name, d.deptname from  employee e join department d
on e.deptId = d.deptid

--We add a couple of new employees who haven't been assigned a dept:
insert into employee(empid, name, salary, age)
values(31, 'Qurat', 20000, 22),
	  (32, 'Ghazala', 50000, 60)

--We add a new department:
insert into department(deptid, deptname, deptlocation)
values(104, 'Helper', 'SXR')

--Printing the list of employees which satisfy the condition 
select e.name, d.deptname from employee e join department d
on e.deptId = d.deptid

--Printing LHS(employee table) even if employees dont satisfy condition (of having dept id):
select e.name, d.deptname from employee e left join department d
on e.deptId = d.deptid

--Printing RHS(dept table) even if department has no assigned employees 
select e.name, d.deptname from employee e right join department d
on e.deptId = d.deptid

-- another way to print dept table:
select e.name, d.deptname from department d left join employee e
on e.deptId = d.deptid

--To print both sides irrespective of whether condition is satisfied or not 
select e.name, d.deptname from employee e full outer join department d
on e.deptId = d.deptid