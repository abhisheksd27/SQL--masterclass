-- Module 07: Subqueries & Nested Queries - 20 Executable Example Scripts

-- Example 1: Scalar subquery in WHERE clause (Employees earning above company average)
SELECT emp_name, salary 
FROM company_employees 
WHERE salary > (SELECT AVG(salary) FROM company_employees);

-- Example 2: Scalar subquery in SELECT projection (Salary variance from company average)
SELECT emp_name, salary, (salary - (SELECT AVG(salary) FROM company_employees)) AS variance_from_avg
FROM company_employees;

-- Example 3: Column subquery with IN operator (Employees working in high-budget departments)
SELECT emp_name, dept_id 
FROM company_employees 
WHERE dept_id IN (SELECT dept_id FROM company_departments WHERE budget > 300000);

-- Example 4: Column subquery with NOT IN (Employees not in Marketing or Executive)
SELECT emp_name, dept_id 
FROM company_employees 
WHERE dept_id NOT IN (SELECT dept_id FROM company_departments WHERE dept_name IN ('Marketing', 'Executive'));

-- Example 5: Correlated subquery in WHERE (Employees earning more than their department average)
SELECT e1.emp_name, e1.dept_id, e1.salary
FROM company_employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) 
    FROM company_employees e2 
    WHERE e2.dept_id = e1.dept_id
);

-- Example 6: Correlated subquery using EXISTS (Employees who have placed at least one order)
SELECT e.emp_id, e.emp_name 
FROM company_employees e
WHERE EXISTS (
    SELECT 1 FROM customer_orders o WHERE o.emp_id = e.emp_id
);

-- Example 7: Correlated subquery using NOT EXISTS (Employees who have placed NO orders)
SELECT e.emp_id, e.emp_name 
FROM company_employees e
WHERE NOT EXISTS (
    SELECT 1 FROM customer_orders o WHERE o.emp_id = e.emp_id
);

-- Example 8: Derived table (Subquery in FROM clause summarizing department payroll)
SELECT dept_summary.dept_id, dept_summary.total_payroll, dept_summary.headcount
FROM (
    SELECT dept_id, SUM(salary) AS total_payroll, COUNT(*) AS headcount
    FROM company_employees
    WHERE dept_id IS NOT NULL
    GROUP BY dept_id
) AS dept_summary
WHERE dept_summary.total_payroll > 100000;

-- Example 9: Subquery evaluating MIN/MAX limits (Earliest hired employee)
SELECT emp_name, hire_date 
FROM company_employees 
WHERE hire_date = (SELECT MIN(hire_date) FROM company_employees);

-- Example 10: Multi-row subquery with ANY/SOME comparison operator emulation
SELECT item_name, selling_price 
FROM store_inventory 
WHERE selling_price > (SELECT MIN(selling_price) FROM store_inventory WHERE category = 'Electronics');

-- Example 11: Multi-row subquery with ALL comparison operator emulation
SELECT item_name, selling_price 
FROM store_inventory 
WHERE selling_price > (SELECT MAX(selling_price) FROM store_inventory WHERE category = 'Electronics');

-- Example 12: Subquery inside INSERT statement
INSERT INTO company_employees (emp_name, dept_id, salary, hire_date)
VALUES ('Hannah', (SELECT dept_id FROM company_departments WHERE dept_name = 'Engineering'), 88000.00, '2026-08-01');

-- Example 13: Subquery inside UPDATE statement (Boost salary for employees in smallest department)
UPDATE company_employees
SET salary = salary * 1.10
WHERE dept_id = (
    SELECT dept_id 
    FROM company_employees 
    WHERE dept_id IS NOT NULL 
    GROUP BY dept_id 
    ORDER BY COUNT(*) ASC 
    LIMIT 1
);

-- Example 14: Subquery inside DELETE statement (Remove test inventory items with 0 orders)
DELETE FROM store_inventory
WHERE item_id NOT IN (SELECT DISTINCT item_id FROM customer_orders WHERE item_id IS NOT NULL);

-- Example 15: Nested subquery (3 levels deep: Employees who bought Electronics category items)
SELECT emp_name 
FROM company_employees 
WHERE emp_id IN (
    SELECT emp_id 
    FROM customer_orders 
    WHERE item_id IN (
        SELECT item_id FROM store_inventory WHERE category = 'Electronics'
    )
);

-- Example 16: Correlated subquery computing running item count ordered by cost
SELECT i1.item_name, i1.unit_cost,
       (SELECT COUNT(*) FROM store_inventory i2 WHERE i2.unit_cost <= i1.unit_cost) AS cost_rank
FROM store_inventory i1
ORDER BY i1.unit_cost ASC;

-- Example 17: Row subquery comparison (Matching multiple columns)
SELECT emp_id, emp_name, dept_id, salary
FROM company_employees
WHERE (dept_id, salary) IN (
    SELECT dept_id, MAX(salary) 
    FROM company_employees 
    WHERE dept_id IS NOT NULL 
    GROUP BY dept_id
);

-- Example 18: Correlated subquery checking aggregate conditions (Items ordered more than 2 times total quantity)
SELECT i.item_name 
FROM store_inventory i
WHERE (SELECT SUM(quantity) FROM customer_orders o WHERE o.item_id = i.item_id) > 2;

-- Example 19: Combining JOIN and Subquery (Highest order amount per employee)
SELECT e.emp_name, max_order.max_qty
FROM company_employees e
JOIN (
    SELECT emp_id, MAX(quantity) AS max_qty 
    FROM customer_orders 
    GROUP BY emp_id
) AS max_order ON e.emp_id = max_order.emp_id;

-- Example 20: Clean up inserted subquery test employee record
DELETE FROM company_employees WHERE emp_name = 'Hannah';
