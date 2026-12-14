CREATE DATABASE employee;

USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100)
);

SHOW TABLES;

CREATE TABLE location (
    location_id INT PRIMARY KEY,
    location VARCHAR(30)
);

SHOW TABLES;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    gender ENUM('M','F'),
    age INT,
    hire_date DATE,
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id) REFERENCES departments(department_id),
    FOREIGN KEY (location_id) REFERENCES location(location_id)
);

DROP DATABASE employee;

CREATE DATABASE employee;

USE employee;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE
);

DESCRIBE departments;
DESCRIBE location;

CREATE TABLE location (
    location_id INT PRIMARY KEY AUTO_INCREMENT,
    location VARCHAR(30) NOT NULL UNIQUE);
    
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    gender ENUM('M','F'),
    age INT CHECK (age >= 18),
    hire_date DATE DEFAULT (CURRENT_DATE),
    designation VARCHAR(100),
    department_id INT,
    location_id INT,
    salary DECIMAL(10,2),

    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),

    FOREIGN KEY (location_id)
        REFERENCES location(location_id)
);


INSERT INTO departments
(department_id, department_name)
VALUES
(1, 'Data Analytics'),
(2, 'Data Engineering'),
(3, 'Human Resources'),
(4, 'Finance');


INSERT INTO location (location)
VALUES
('Trivandrum'),
('Chennai'),
('Bangalore'),
('Kochi');

INSERT INTO employees
(employee_id, employee_name, gender, age, designation,
 department_id, location_id, salary)
VALUES
(101, 'Arun', 'M', 25, 'Data Analyst', 1, 1, 45000),
(102, 'Priya', 'F', 28, 'Data Engineer', 2, 2, 55000),
(103, 'Rahul', 'M', 30, 'HR Executive', 3, 3, 40000),
(104, 'Anjali', 'F', 26, 'Financial Analyst', 4, 4, 48000);

SELECT * FROM departments;
SELECT * FROM location;
SELECT * FROM employees;

