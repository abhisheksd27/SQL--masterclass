-- Module 01: SQL Basics & Data Types - 20 Executable Example Scripts

-- Example 1: Basic SELECT statement selecting specific columns
-- Demonstrates selecting column subsets from a table.
SELECT employee_id, first_name, last_name, salary FROM employees;

-- Example 2: Selecting all columns using the wildcard operator (*)
-- Selects every attribute in table insertion order.
SELECT * FROM employees;

-- Example 3: Renaming output columns using column aliases (AS keyword)
-- Enhances output readability without changing table definitions.
SELECT first_name AS forename, last_name AS surname, salary AS annual_pay FROM employees;

-- Example 4: Performing arithmetic calculations on columns
-- Calculates monthly salary from annual salary.
SELECT first_name, last_name, salary, (salary / 12) AS monthly_salary FROM employees;

-- Example 5: Basic string concatenation
-- Combines first_name and last_name into full_name.
SELECT employee_id, (first_name || ' ' || last_name) AS full_name FROM employees;

-- Example 6: Filtering rows with WHERE clause using exact numeric match
-- Retrieves employees belonging to department_id 1.
SELECT first_name, last_name, department_id FROM employees WHERE department_id = 1;

-- Example 7: Filtering text data using single-quote string comparison
-- Case-sensitive string matching for specific email address.
SELECT * FROM employees WHERE email = 'alice.smith@example.com';

-- Example 8: Querying boolean status flags
-- Returns only active employees (where is_active = 1 / TRUE).
SELECT employee_id, first_name, is_active FROM employees WHERE is_active = 1;

-- Example 9: Comparing floating point and decimal numbers
-- Finds employees earning strictly greater than 70000.
SELECT first_name, salary FROM employees WHERE salary > 70000.00;

-- Example 10: Date filtering using ISO YYYY-MM-DD date format
-- Retrieves employees hired after January 1st, 2021.
SELECT first_name, hire_date FROM employees WHERE hire_date > '2021-01-01';

-- Example 11: Using literal values and constants in SELECT list
-- Appends a static status text string column to every output row.
SELECT first_name, last_name, 'Full Time' AS employment_type FROM employees;

-- Example 12: Combining WHERE conditions using logical AND
-- Selects active employees earning more than 80000.
SELECT * FROM employees WHERE is_active = 1 AND salary > 80000;

-- Example 13: Sorting result set with ORDER BY (Ascending)
-- Orders employees from lowest salary to highest.
SELECT first_name, salary FROM employees ORDER BY salary ASC;

-- Example 14: Sorting result set with ORDER BY (Descending)
-- Orders employees by hire date from most recent to oldest.
SELECT first_name, hire_date FROM employees ORDER BY hire_date DESC;

-- Example 15: Multi-column sorting
-- Sorts by department_id ascending, then by salary descending within each department.
SELECT department_id, first_name, salary FROM employees ORDER BY department_id ASC, salary DESC;

-- Example 16: Restricting returned rows using LIMIT
-- Retrieves top 3 highest paid employees.
SELECT first_name, salary FROM employees ORDER BY salary DESC LIMIT 3;

-- Example 17: Pagination using LIMIT and OFFSET
-- Skips the top 2 highest paid employees and fetches the next 2.
SELECT first_name, salary FROM employees ORDER BY salary DESC LIMIT 2 OFFSET 2;

-- Example 18: Selecting unique values using DISTINCT
-- Lists all distinct department IDs present in employees table.
SELECT DISTINCT department_id FROM employees;

-- Example 19: Handling NULL values with IS NULL check
-- Returns employees whose department_id is not assigned (NULL).
SELECT * FROM employees WHERE department_id IS NULL;

-- Example 20: Comprehensive query applying execution order clauses
-- SELECT with WHERE, ORDER BY, and LIMIT combined.
SELECT employee_id, (first_name || ' ' || last_name) AS name, salary 
FROM employees 
WHERE is_active = 1 AND salary >= 60000 
ORDER BY salary DESC 
LIMIT 5;
