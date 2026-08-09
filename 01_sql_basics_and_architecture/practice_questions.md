# Module 01: SQL Basics & Architecture - Practice Questions & Solutions

This document contains **16 practice questions** designed to solidify your understanding of SQL basics, relational concepts, data types, and core querying syntax.

---

## 🟢 Basic Level Questions

### Q1: Select specific employee information
**Question**: Write a query to retrieve the `first_name`, `last_name`, and `hire_date` of all employees from the `employees` table.

**Solution**:
```sql
SELECT first_name, last_name, hire_date 
FROM employees;
```
**Explanation**:
- The `SELECT` clause lists the exact columns desired.
- The `FROM` clause specifies the target table (`employees`).
- Explicitly specifying column names is preferable over `SELECT *` in production queries to minimize IO load.

---

### Q2: Column Aliases & Custom Headings
**Question**: Retrieve all employees' first names and salaries, displaying `first_name` as `Employee_Name` and `salary` as `Annual_Salary_USD`.

**Solution**:
```sql
SELECT first_name AS Employee_Name, salary AS Annual_Salary_USD 
FROM employees;
```
**Explanation**:
- The `AS` keyword defines column aliases, modifying output column headers without altering database schema.

---

### Q3: Simple Filtering with Numeric Conditions
**Question**: Find all employees whose annual salary is less than or equal to $65,000.00.

**Solution**:
```sql
SELECT employee_id, first_name, last_name, salary 
FROM employees 
WHERE salary <= 65000.00;
```
**Explanation**:
- The `WHERE` clause evaluates the relational comparison `<= 65000.00` for every row. Only rows evaluating to `TRUE` are included in the result.

---

### Q4: Filtering Inactive Records
**Question**: Write a query to display all inactive employees (`is_active = 0`).

**Solution**:
```sql
SELECT employee_id, first_name, last_name 
FROM employees 
WHERE is_active = 0;
```
**Explanation**:
- SQLite stores boolean values as integers (`0` for `FALSE`, `1` for `TRUE`). Filtering `WHERE is_active = 0` selects deactivated accounts.

---

### Q5: String Concatenation Output
**Question**: Generate a column named `employee_summary` that combines `first_name`, `last_name`, and their `email` in the format: `First Last (email@example.com)`.

**Solution**:
```sql
SELECT (first_name || ' ' || last_name || ' (' || email || ')') AS employee_summary 
FROM employees;
```
**Explanation**:
- The string concatenation operator `||` merges literal text strings and column values sequentially.

---

## 🟡 Intermediate Level Questions

### Q6: Multi-Condition Filtering with Logical Operators
**Question**: Find all active employees hired after January 1, 2021, earning more than $70,000.

**Solution**:
```sql
SELECT employee_id, first_name, hire_date, salary 
FROM employees 
WHERE is_active = 1 
  AND hire_date > '2021-01-01' 
  AND salary > 70000;
```
**Explanation**:
- The `AND` logical operator requires all three expressions (`is_active = 1`, `hire_date > '2021-01-01'`, `salary > 70000`) to be `TRUE` simultaneously.

---

### Q7: Date Range Arithmetic Calculation
**Question**: Write a query to calculate the daily salary for each employee (assuming 260 working days per year). Display `first_name`, `salary`, and `daily_rate` rounded implicitly.

**Solution**:
```sql
SELECT first_name, salary, (salary / 260.0) AS daily_rate 
FROM employees;
```
**Explanation**:
- Dividing by `260.0` (floating point) ensures precise decimal arithmetic rather than integer truncation.

---

### Q8: Sorting by Multiple Criteria
**Question**: List all employees sorted primarily by `department_id` in ascending order, and secondarily by `salary` in descending order.

**Solution**:
```sql
SELECT employee_id, department_id, first_name, salary 
FROM employees 
ORDER BY department_id ASC, salary DESC;
```
**Explanation**:
- `ORDER BY` evaluates left-to-right. Rows are grouped by `department_id` first. Within each department, rows are sorted from highest salary to lowest.

---

### Q9: Distinct Value Extraction
**Question**: Write a query to find all unique department locations stored in the `departments` table.

**Solution**:
```sql
SELECT DISTINCT location 
FROM departments;
```
**Explanation**:
- `DISTINCT` eliminates duplicate output values after processing rows.

---

### Q10: Top-N Queries with Ordering
**Question**: Retrieve the top 2 highest earning employees from the `employees` table.

**Solution**:
```sql
SELECT first_name, last_name, salary 
FROM employees 
ORDER BY salary DESC 
LIMIT 2;
```
**Explanation**:
- Sorting by `salary DESC` orders highest salaries first; `LIMIT 2` restricts output to the first two rows.

---

## 🔴 Advanced Level Questions

### Q11: Pagination Logic with OFFSET
**Question**: Retrieve the 3rd and 4th highest earning employees from the dataset (page 2, size 2).

**Solution**:
```sql
SELECT first_name, last_name, salary 
FROM employees 
ORDER BY salary DESC 
LIMIT 2 OFFSET 2;
```
**Explanation**:
- `OFFSET 2` skips the top 2 records; `LIMIT 2` takes the subsequent 2 rows.

---

### Q12: Logical Processing Execution Order Trace
**Question**: Explain why the following query fails, and provide the corrected version:
```sql
-- FAILING QUERY:
SELECT first_name, salary / 12 AS monthly_pay 
FROM employees 
WHERE monthly_pay > 5000;
```

**Solution**:
```sql
-- CORRECTED QUERY:
SELECT first_name, salary / 12 AS monthly_pay 
FROM employees 
WHERE (salary / 12) > 5000;
```
**Explanation**:
- Logical Execution Order evaluates `WHERE` **before** `SELECT`.
- Because `SELECT` has not executed yet when `WHERE` runs, column alias `monthly_pay` does not exist during `WHERE` evaluation. The expression must be explicitly repeated in `WHERE`.

---

### Q13: Identifying NULL Foreign Keys
**Question**: Write a query to find all employees who have not been assigned to any department (`department_id IS NULL`).

**Solution**:
```sql
SELECT employee_id, first_name, last_name 
FROM employees 
WHERE department_id IS NULL;
```
**Explanation**:
- In SQL, `NULL` represents missing or unknown values. Equality comparison (`department_id = NULL`) returns `UNKNOWN`/`FALSE`. `IS NULL` or `IS NOT NULL` operators must be used.

---

### Q14: Filtering Text with Case Invariance
**Question**: Find the department named 'engineering' regardless of whether the user inputs lower or upper case text.

**Solution**:
```sql
SELECT * 
FROM departments 
WHERE LOWER(department_name) = 'engineering';
```
**Explanation**:
- `LOWER()` converts the column value to lowercase before comparing, guaranteeing case-insensitive matching.

---

### Q15: Complex Multi-Condition Precedence
**Question**: Retrieve employees who are EITHER in department 1 AND earn over $80,000 OR in department 2 AND earn over $50,000.

**Solution**:
```sql
SELECT employee_id, first_name, department_id, salary 
FROM employees 
WHERE (department_id = 1 AND salary > 80000) 
   OR (department_id = 2 AND salary > 50000);
```
**Explanation**:
- Parentheses `()` explicitly define operator precedence. `AND` evaluates before `OR`, but parentheses ensure readability and eliminate ambiguity.

---

### Q16: Calculating Percentage Ratios Per Row
**Question**: Calculate what percentage each employee's salary represents relative to a baseline threshold of $100,000. Display `first_name`, `salary`, and `pct_of_100k`.

**Solution**:
```sql
SELECT first_name, salary, (salary / 100000.0 * 100.0) AS pct_of_100k 
FROM employees;
```
**Explanation**:
- Computes `(salary / 100000.0) * 100`, providing precise floating-point percentage per employee.
