-- Module 09: Window Functions - Schema & Seed Data

DROP TABLE IF EXISTS daily_stock_prices;
DROP TABLE IF EXISTS employee_payroll;

CREATE TABLE employee_payroll (
    emp_id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL
);

CREATE TABLE daily_stock_prices (
    trade_id INTEGER PRIMARY KEY AUTOINCREMENT,
    ticker VARCHAR(10) NOT NULL,
    trade_date DATE NOT NULL,
    closing_price DECIMAL(10,2) NOT NULL,
    volume INTEGER
);

INSERT INTO employee_payroll (emp_name, department, salary, hire_date) VALUES
('Alice', 'Engineering', 95000.00, '2021-03-15'),
('Bob', 'Engineering', 95000.00, '2020-06-01'),
('Charlie', 'Engineering', 75000.00, '2022-01-10'),
('Diana', 'Sales', 110000.00, '2019-11-20'),
('Evan', 'Sales', 62000.00, '2023-04-05'),
('Fiona', 'Sales', 62000.00, '2021-09-12'),
('George', 'Marketing', 83000.00, '2022-08-30'),
('Hannah', 'Marketing', 54000.00, '2023-01-15');

INSERT INTO daily_stock_prices (ticker, trade_date, closing_price, volume) VALUES
('AAPL', '2026-07-01', 180.00, 1000000),
('AAPL', '2026-07-02', 182.50, 1200000),
('AAPL', '2026-07-03', 181.00, 950000),
('AAPL', '2026-07-06', 185.00, 1500000),
('AAPL', '2026-07-07', 188.00, 1800000),
('MSFT', '2026-07-01', 340.00, 800000),
('MSFT', '2026-07-02', 342.00, 850000),
('MSFT', '2026-07-03', 345.00, 900000),
('MSFT', '2026-07-06', 341.00, 750000),
('MSFT', '2026-07-07', 348.00, 1100000);
