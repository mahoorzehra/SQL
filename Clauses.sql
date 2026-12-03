/* Clauses: SQL clauses are the core building blocks of a SQL statement, each performing a specific task to retrieve, filter, group, or organize data in a database

1. from
2. where
3. orderby
4. groupby
5. top
6. like
7. having
*/
drop table employee
create table employee
(
id int primary key,
name varchar(30) not null,
email varchar(40) unique,
address varchar(50) default 'SXR',
age int check (age>=18),
salary int 
)

--data of 30 people
INSERT INTO employee (id, name, email, address, age, salary)
VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', 'SXR', 24, 35000),
(2, 'Sana Mir', 'sana@gmail.com', 'SXR', 26, 42000),
(3, 'Rahul Gupta', 'rahul@gmail.com', 'Jammu', 29, 50000),
(4, 'Ayesha Khan', 'ayesha@gmail.com', 'Delhi', 23, 30000),
(5, 'Kabir Bhat', 'kabir@gmail.com', 'SXR', 32, 65000),
(6, 'Zoya Ahmed', 'zoya@gmail.com', 'Mumbai', 27, 48000),
(7, 'Aditya Verma', 'aditya@gmail.com', 'SXR', 35, 75000),
(8, 'Mehak Jan', 'mehak@gmail.com', 'SXR', 22, 28000),
(9, 'Rohan Mehta', 'rohan@gmail.com', 'Pune', 31, 58000),
(10, 'Inaya Shah', 'inaya@gmail.com', 'SXR', 25, 39000),
(11, 'Arjun Kaul', 'arjun@gmail.com', 'Jammu', 28, 45000),
(12, 'Hiba Rashid', 'hiba@gmail.com', 'SXR', 30, 55000),
(13, 'Vivaan Kapoor', 'vivaan@gmail.com', 'Chandigarh', 33, 70000),
(14, 'Maira Hussain', 'maira@gmail.com', 'SXR', 21, 25000),
(15, 'Rehan Lone', 'rehan@gmail.com', 'SXR', 38, 85000),
(16, 'Priya Sharma', 'priya@gmail.com', 'Bangalore', 26, 46000),
(17, 'Danish Ahmad', 'danish@gmail.com', 'SXR', 29, 52000),
(18, 'Ananya Singh', 'ananya@gmail.com', 'Delhi', 24, 36000),
(19, 'Sameer Wani', 'sameer@gmail.com', 'SXR', 41, 95000),
(20, 'Ishita Jain', 'ishita@gmail.com', 'Jaipur', 27, 44000),
(21, 'Faizan Dar', 'faizan@gmail.com', 'SXR', 34, 68000),
(22, 'Riya Gupta', 'riya@gmail.com', 'SXR', 23, 32000),
(23, 'Omar Farooq', 'omar@gmail.com', 'Hyderabad', 36, 80000),
(24, 'Nida Ali', 'nida@gmail.com', 'SXR', 28, 49000),
(25, 'Karan Malhotra', 'karan@gmail.com', 'Chennai', 39, 90000),
(26, 'Saba Qureshi', 'saba@gmail.com', 'SXR', 25, 41000),
(27, 'Yash Gupta', 'yash@gmail.com', 'Delhi', 31, 62000),
(28, 'Maryam Bhat', 'maryam@gmail.com', 'SXR', 22, 29000),
(29, 'Ayaan Mir', 'ayaan@gmail.com', 'SXR', 45, 110000),
(30, 'Tanya Kapoor', 'tanya@gmail.com', 'Pune', 30, 57000);

SELECT * FROM employee;

--sorting data in ascending/descending order by age:
select * from employee
--order by age --> gives ascending
order by age desc

--filter out employee with id = 11
select * from employee 
where id=11

--filter out employees age>25
select * from employee 
where age>25

--filter oldest employee
select top 1 * from employee 
order by age desc

--filter top 3 oldest employees
select top 3 * from employee 
order by age desc

--filter out highest salary
select top 1 * from employee 
order by salary desc

--filter out top 3 highest salaries
select top 3 * from employee 
order by salary desc

--Multiple condition: and
select * from employee
where address = 'SXR' and salary>50000

--Multiple condition: or
select * from employee
where address = 'SXR' or salary>60000

--to get a range
--Method 1:
select * from employee
where salary>30000 and salary<=50000

--Method 2:
select * from employee
where salary between 30000 and 50000

--Filter out names starting with a
select * from employee
where name like 'a%'

--Filter out names ending with a
select * from employee
where name like '%a'

--Group by
select address, count (*) from employee
group by address

--aggregate functions used with groupby:
--maximum:
select max (salary) from employee
--minimum:
select min (salary) from employee
--minimum with named column:
select min (salary) as minimum_salary from employee   
--average:
select avg (salary) from employee

--To show average salary associated with every address:
select address, avg (salary) from employee
group by address

--To verify we can check avg:
select * from employee
where address = 'SXR'

--To group employees on the basis of age:
select age, count(*) from employee
group by age

-- total salary per age group:
select age, sum(salary) from employee
group by age

--total expenditure per state:
select address, sum(salary) as salary from employee
group by address 

--having clause:
--areas having more than one person:
select address, count(*) from employee
group by address
having count (*) > 1

--address earning > avg
select address, avg(salary) from employee
group by address
having avg(salary) >35000

--sum of salaries of each dept whose salaries sum > 35000
select address, sum(salary) from employee
group by address
having sum(salary)>100000

--each area has how many people
select address, count (*) as no_employee from employee
group by address
order by no_employee desc

--avg age per area >27
select address, avg(age) from employee
group by address
having avg(age) >27