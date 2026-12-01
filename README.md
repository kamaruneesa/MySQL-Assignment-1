# MySQL-Assignment-1
DDL Commands &amp;Constraints
-- ==========================================================
-- MySQL Assignment 1 – DDL Commands & Constraints
-- ==========================================================

-- ----------------------------------------------------------
-- PART 1: DDL COMMANDS
-- ----------------------------------------------------------

-- 1. Database & Table Creation (CREATE)
CREATE DATABASE IF NOT EXISTS employee;
USE employee;

CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

CREATE TABLE Location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M', 'F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);
-- 2. Table Alteration (ALTER)
ALTER TABLE Employees
ADD COLUMN email VARCHAR(100) UNIQUE;

ALTER TABLE Employees
MODIFY COLUMN designation TEXT;

ALTER TABLE Employees
DROP COLUMN age;

ALTER TABLE Employees
RENAME COLUMN hire_date TO date_of_joining;

-- 3. Table Renaming (RENAME)
RENAME TABLE Departments TO Departments_Info;
RENAME TABLE Location TO Locations;

-- 4. Table Truncation (TRUNCATE)
TRUNCATE TABLE Employees;

-- 5. Database & Table Dropping (DROP)
DROP TABLE IF EXISTS Employees;
DROP DATABASE IF EXISTS employee;


-- ----------------------------------------------------------
-- PART 2: CONSTRAINTS & DATABASE RECREATION
-- ----------------------------------------------------------

-- 1. Database Recreation
DROP DATABASE IF EXISTS employee;
CREATE DATABASE employee;
USE employee;

-- 2. Departments Table
CREATE TABLE Departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

-- 3. Location Table
CREATE TABLE Location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE
);

-- 4. Employees Table
CREATE TABLE Employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT,
    employee_name VARCHAR(50) NOT NULL,
    gender CHAR(1) CHECK (gender IN ('M', 'F')),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10, 2),
    FOREIGN KEY (department_id) REFERENCES Departments(department_id),
    FOREIGN KEY (location_id) REFERENCES Location(location_id)
);

-- Verify Table Structures
DESCRIBE Departments;
DESCRIBE Location;
DESCRIBE Employees;
