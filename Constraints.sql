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