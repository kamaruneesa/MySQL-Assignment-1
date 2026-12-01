# MySQL-Assignment-1
# MySQL Assignment 1 – DDL Commands & Constraints



## Database Schema
The `employee` database consists of three interrelated tables:
1. **`Departments`**: Stores department details (`department_id`, `department_name`).
2. **`Locations`**: Stores office locations (`location_id`, `location`).
3. **`Employees`**: Stores employee records linked to departments and locations (`employee_id`, `employee_name`, `gender`, `age`, `hire_date`, `designation`, `department_id`, `location_id`, `salary`).


### Part 1: DDL Commands
* **`CREATE`**: Creating the `employee` database and its tables (`Departments`, `Location`, `Employees`) with primary and foreign keys.
* create database employee;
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

* **`ALTER`**: Adding the `email` column, modifying the `designation` column length, dropping the `age` column, and renaming `hire_date` to `date_of_joining`.
* alter table employees
add column email varchar(100)unique;
alter table employees
modify  column designation text ;
alter table employees
drop column age;
alter table employees
rename column hire_date to date_of_joining;

* **`RENAME`**: Renaming `Departments` to `Departments_Info` and `Location` to `Locations`.
* -- table renaming
rename table
departments to department_info;
rename table
location to locations;

* **`TRUNCATE`**: Removing all records from the `Employees` table while preserving its structure.
* -- table truncation
 truncate table employees;
 
 -- database & table dropping
 drop table if exists employees;
 drop database if exists employee;

* **`DROP`**: Dropping the `Employees` table and the `employee` database.
*  -- database & table dropping
 drop table if exists employees;
 drop database if exists employee;
 

### Part 2: Database Recreation & Constraints
* **Primary Key & Auto Increment**: Implemented `PRIMARY KEY` on `department_id` and `PRIMARY KEY AUTO_INCREMENT` on `location_id` and `employee_id`.
*  -- constraints:
 
 create database employee;
use employee;
create table departments(
department_id int primary key,

* **Not Null & Unique**: Applied `NOT NULL UNIQUE` on `department_name` and `location`, and `NOT NULL` on `employee_name`.
* create table location (
location_id int primary key auto_increment,
location varchar(30) not null unique);

* **Check Constraints**: Restricted `gender` to `'M'` or `'F'` using `CHECK (gender IN ('M', 'F'))` and enforced minimum age using `CHECK (age >= 18)`.
* 
* **Default Constraint**: Configured `hire_date` to automatically default to `CURRENT_DATE`.
* **Foreign Keys**: Linked `Employees` to `Departments` and `Locations` via `department_id` and `location_id`.
* create table employees(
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


