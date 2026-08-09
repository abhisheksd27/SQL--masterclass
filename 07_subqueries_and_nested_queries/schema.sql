-- Module 07: Subqueries & Nested Queries - Schema & Seed Data

DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS store_inventory;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS company_employees;

CREATE TABLE company_departments (
    dept_id INTEGER PRIMARY KEY AUTOINCREMENT,
    dept_name VARCHAR(50) NOT NULL,
    budget DECIMAL(12,2)
);

CREATE TABLE company_employees (
    emp_id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    dept_id INTEGER,
    salary DECIMAL(10,2),
    hire_date DATE,
    FOREIGN KEY (dept_id) REFERENCES company_departments(dept_id)
);

CREATE TABLE store_inventory (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    item_name VARCHAR(100) NOT NULL,
    category VARCHAR(50),
    unit_cost DECIMAL(10,2),
    selling_price DECIMAL(10,2)
);

CREATE TABLE customer_orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_id INTEGER,
    item_id INTEGER,
    quantity INTEGER,
    order_date DATE,
    FOREIGN KEY (emp_id) REFERENCES company_employees(emp_id),
    FOREIGN KEY (item_id) REFERENCES store_inventory(item_id)
);

INSERT INTO company_departments (dept_name, budget) VALUES
('Engineering', 500000.00),
('Marketing', 200000.00),
('Sales', 350000.00),
('Executive', 800000.00);

INSERT INTO company_employees (emp_name, dept_id, salary, hire_date) VALUES
('Alice', 1, 95000.00, '2021-03-15'),
('Bob', 1, 75000.00, '2022-06-01'),
('Charlie', 2, 62000.00, '2020-01-10'),
('Diana', 3, 110000.00, '2019-11-20'),
('Evan', 3, 48000.00, '2023-04-05'),
('Fiona', 4, 150000.00, '2018-09-12'),
('George', NULL, 54000.00, '2022-08-30');

INSERT INTO store_inventory (item_name, category, unit_cost, selling_price) VALUES
('Laptop Pro', 'Electronics', 800.00, 1200.00),
('Monitor 27', 'Electronics', 150.00, 300.00),
('Desk Chair', 'Furniture', 100.00, 250.00),
('Coffee Mug', 'Kitchen', 2.00, 10.00),
('Wireless Mouse', 'Electronics', 15.00, 45.00);

INSERT INTO customer_orders (emp_id, item_id, quantity, order_date) VALUES
(1, 1, 2, '2026-07-01'),
(1, 2, 1, '2026-07-02'),
(2, 5, 3, '2026-07-03'),
(4, 3, 1, '2026-07-04'),
(4, 1, 1, '2026-07-05'),
(6, 4, 10, '2026-07-06');
