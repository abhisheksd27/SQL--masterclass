-- Module 01: SQL Basics & Data Types - Schema & Seed Data

DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY AUTOINCREMENT,
    department_name VARCHAR(50) NOT NULL,
    location VARCHAR(50) DEFAULT 'Headquarters'
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    salary DECIMAL(10, 2) CHECK(salary >= 0),
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT 1,
    department_id INTEGER,
    FOREIGN KEY (department_id) REFERENCES departments(department_id)
);

INSERT INTO departments (department_name, location) VALUES
('Engineering', 'San Francisco'),
('Sales', 'New York'),
('Marketing', 'Chicago'),
('Human Resources', 'Headquarters');

INSERT INTO employees (first_name, last_name, email, salary, hire_date, is_active, department_id) VALUES
('Alice', 'Smith', 'alice.smith@example.com', 95000.00, '2021-03-15', 1, 1),
('Bob', 'Jones', 'bob.jones@example.com', 75000.50, '2020-06-01', 1, 1),
('Charlie', 'Brown', 'charlie.brown@example.com', 62000.00, '2022-01-10', 1, 2),
('Diana', 'Prince', 'diana.prince@example.com', 110000.00, '2019-11-20', 1, 1),
('Evan', 'Wright', 'evan.wright@example.com', 48000.00, '2023-04-05', 0, 3),
('Fiona', 'Gallagher', 'fiona.g@example.com', 83000.00, '2021-09-12', 1, 4),
('George', 'Clark', 'george.clark@example.com', 54000.75, '2022-08-30', 1, 2);
