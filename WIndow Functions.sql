/*Windows function: A window function is a SQL function that performs calculations across a set of rows
related to the current row, without collapsing the rows into a single output.*/

--ROW_NUMBER(): assigns a unique sequential number to every row within a window, according to the specified ordering.
--To get a list of employees with a column representing avg salary of their department
select *, row_number() over (order by salary desc) as rn
from employee 

--RANK() assigns ranks to rows according to a specified ordering. Rows having equal values receive the same rank, and the subsequent rank is skipped accordingly.
--windows function rank 
select *, rank() over (order by salary desc) as rk
from employee 

--DENSE_RANK() assigns ranks to rows according to a specified ordering. Rows having equal values receive the same rank, but subsequent ranks are not skipped.
--windows repetitive rank
select *, dense_rank() over (order by salary desc) as rk
from employee 

--Display every employee's name, salary, department ID and the total salary expenditure of their respective department.
select  name, salary, deptid, sum(salary)  over (order by salary desc) as sum_salary
from employee 

--Using Multiple Aggregate Functions Together
--Display every employee's name, salary, department ID, average salary and total salary of their respective department.
select  name, salary, deptid, 
avg(salary) over (order by salary desc) as avg_salary,
sum(salary) over (order by salary desc) as sum_salary
from employee 

--Q: We want to know the difference between avg salary of department and employee salary
select name, salary, deptid, avg(salary) over(partition by deptid) as avg_salary,
salary - avg(salary) over(partition by deptid) as difference
from employee

--Q: We need a new column with previous employee's salary to compare with current employee's salary
select empid, name, deptid, salary, lag(salary,1)
over(partition by deptid order by salary desc) as previous_salary 
from employee

--Q: Now we want to compare with subsequent salary
select empid, name, deptid, salary, lead(salary,1)
over(partition by deptid order by salary desc) as next_salary 
from employee