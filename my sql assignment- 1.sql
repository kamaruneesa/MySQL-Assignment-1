create database employee;
use employee;
-- table creation
create table Departments(
department_id int primary key,
department_name varchar(100) not null unique);

create table Location (
location_id int primary key ,
location varchar(30) not null unique);

create table Employees(
employee_id int primary key ,
employee_name varchar(50) not null ,
gender enum("M","F"),
age int,
hire_date date,
designation varchar(100),
department_id int,
location_id int,
salary decimal (10,2),
foreign key (department_id)references Departments(department_id),
foreign key (location_id) references Location (location_id));
select *from employees;
-- table altearation
use employee;

alter table employees
add column email varchar(100)unique;
alter table employees
modify  column designation text ;
alter table employees
drop column age;
alter table employees
rename column hire_date to date_of_joining;

-- table renaming
rename table
departments to department_info;
rename table
location to locations;

-- table truncation
 truncate table employees;
 
 -- database & table dropping
 drop table if exists employees;
 drop database if exists employee;
 
 -- constraints:
 
 create database employee;
use employee;
create table departments(
department_id int primary key,
department_name varchar(100)not null unique);

create table location (
location_id int primary key auto_increment,
location varchar(30) not null unique);

create table employees(
employee_id int primary key auto_increment,
employee_name varchar(50) not null,
gender char(1) check (gender in ("M","F")),
age int check(age>=18),
hire_date date default(current_date),
designetion varchar(100),
department_id int,
location_id int,
foreign key( department_id ) references departments(department_id),
foreign key(location_id) references location(location_id),
salary decimal(10,2));
select*from employees;
select*from departments;
select*from location;





 
