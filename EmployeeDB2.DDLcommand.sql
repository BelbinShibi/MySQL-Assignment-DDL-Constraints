CREATE DATABASE employee_practice;

USE employee_practice;

CREATE TABLE departments (
    department_id INT,
    department_name VARCHAR(100)
);

CREATE TABLE location (
    location_id INT,
    location VARCHAR(30)
);

CREATE TABLE employees (
    employee_id INT,
    employee_name VARCHAR(50),
    gender VARCHAR(10),
    age INT,
    hire_date DATE,
    designation VARCHAR(50),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2)
);

ALTER TABLE employees
ADD COLUMN email VARCHAR(100);

DESCRIBE employees;

ALTER TABLE employees
MODIFY COLUMN designation VARCHAR(100);

ALTER TABLE employees
DROP COLUMN age;

ALTER TABLE employees
RENAME COLUMN hire_date TO date_of_joining;

RENAME TABLE departments TO departments_info;
RENAME TABLE location TO locations;
TRUNCATE TABLE employees;
DROP TABLE employees;
DROP DATABASE employee_practice;

SHOW TABLES;
SHOW DATABASES;