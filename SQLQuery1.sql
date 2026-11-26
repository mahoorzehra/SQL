use ILSSQL
Create table student
(
	Roll_no int,
	name varchar(30),
	class varchar(20)
)
select * from STUDENT

alter table student
add address varchar(25)

alter table student 
drop column address