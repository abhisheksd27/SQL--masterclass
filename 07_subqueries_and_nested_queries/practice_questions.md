# Module 07: Subqueries & Nested Queries - Practice Questions & Solutions

This document contains **16 practice questions** focused on scalar subqueries, correlated subqueries, derived tables, and `EXISTS` vs `IN` predicates.

---

## 🟢 Basic Level Questions

### Q1: Scalar Subquery Filtering
**Question**: Write a query to find all employees whose salary is strictly greater than the overall company average salary.

**Solution**:
```sql
SELECT emp_name, salary 
FROM company_employees 
WHERE salary > (SELECT AVG(salary) FROM company_employees);
```
**Explanation**:
- The scalar subquery `(SELECT AVG(salary) FROM company_employees)` evaluates to a single numeric value, used by `WHERE` to filter rows.

---

### Q2: Subquery with IN Operator
**Question**: Retrieve all employees working in departments that have a budget exceeding $300,000.00.

**Solution**:
```sql
SELECT emp_name, dept_id 
FROM company_employees 
WHERE dept_id IN (
    SELECT dept_id 
    FROM company_departments 
    WHERE budget > 300000.00
);
```
**Explanation**:
- The inner query returns a list of matching `dept_id` integers; `IN` matches candidate employee department IDs against this set.

---

### Q3: Finding Min/Max Subquery Bounds
**Question**: Retrieve the name and hire date of the employee who was hired most recently.

**Solution**:
```sql
SELECT emp_name, hire_date 
FROM company_employees 
WHERE hire_date = (SELECT MAX(hire_date) FROM company_employees);
```
**Explanation**:
- Finds the maximum (most recent) date value across the table and filters for matching employee rows.

---

### Q4: Subquery in Projection SELECT List
**Question**: For each employee, display `emp_name`, `salary`, and the difference between their salary and the maximum salary in the entire company.

**Solution**:
```sql
SELECT emp_name, salary, 
       ((SELECT MAX(salary) FROM company_employees) - salary) AS diff_from_max 
FROM company_employees;
```
**Explanation**:
- Evaluates the scalar subquery inside the column projection list for every output row.

---

### Q5: Subquery-Driven DELETE
**Question**: Delete all customer orders associated with items in the `Kitchen` category.

**Solution**:
```sql
DELETE FROM customer_orders
WHERE item_id IN (
    SELECT item_id 
    FROM store_inventory 
    WHERE category = 'Kitchen'
);
```
**Explanation**:
- Inner subquery resolves item IDs for category 'Kitchen'; outer `DELETE` removes dependent order records.

---

## 🟡 Intermediate Level Questions

### Q6: Correlated Subquery for Department Average
**Question**: Write a correlated subquery to find all employees earning more than the average salary of THEIR specific department.

**Solution**:
```sql
SELECT e1.emp_name, e1.dept_id, e1.salary 
FROM company_employees e1
WHERE e1.salary > (
    SELECT AVG(e2.salary) 
    FROM company_employees e2 
    WHERE e2.dept_id = e1.dept_id
);
```
**Explanation**:
- Inner query references outer row attribute `e1.dept_id`, computing department-specific averages iteratively.

---

### Q7: Using EXISTS for Row Match Check
**Question**: Find all employees who have placed at least one order in `customer_orders` using `EXISTS`.

**Solution**:
```sql
SELECT e.emp_id, e.emp_name 
FROM company_employees e
WHERE EXISTS (
    SELECT 1 
    FROM customer_orders o 
    WHERE o.emp_id = e.emp_id
);
```
**Explanation**:
- `EXISTS` returns `TRUE` as soon as the first matching order row is found for candidate employee `e.emp_id`.

---

### Q8: Anti-Join Pattern via NOT EXISTS
**Question**: Write a query using `NOT EXISTS` to find all inventory items that have NEVER been ordered.

**Solution**:
```sql
SELECT i.item_id, i.item_name 
FROM store_inventory i
WHERE NOT EXISTS (
    SELECT 1 
    FROM customer_orders o 
    WHERE o.item_id = i.item_id
);
```
**Explanation**:
- Correlated subquery checks for matching order records; `NOT EXISTS` selects inventory items with zero order history.

---

### Q9: Derived Table Aggregation
**Question**: Write a query using a subquery in the `FROM` clause (derived table) to select departments whose average employee salary exceeds $70,000.00.

**Solution**:
```sql
SELECT dept_stats.dept_id, dept_stats.avg_sal 
FROM (
    SELECT dept_id, AVG(salary) AS avg_sal 
    FROM company_employees 
    WHERE dept_id IS NOT NULL 
    GROUP BY dept_id
) AS dept_stats
WHERE dept_stats.avg_sal > 70000.00;
```
**Explanation**:
- The derived table `dept_stats` summarizes average salaries by department; outer query applies predicate filtering.

---

### Q10: Subquery inside UPDATE
**Question**: Increase the budget of all departments by 15% if they contain at least one employee earning over $100,000.00.

**Solution**:
```sql
UPDATE company_departments
SET budget = budget * 1.15
WHERE dept_id IN (
    SELECT DISTINCT dept_id 
    FROM company_employees 
    WHERE salary > 100000.00 AND dept_id IS NOT NULL
);
```
**Explanation**:
- Inner query finds department IDs containing high earners; outer `UPDATE` modifies their budgets.

---

## 🔴 Advanced Level Questions

### Q11: NOT IN with NULL Subquery Trap
**Question**: Explain why `WHERE dept_id NOT IN (SELECT dept_id FROM company_employees)` evaluates to zero rows if `company_employees` contains a `NULL` value in `dept_id`. How do you fix it?

**Solution**:
- If any returned subquery element is `NULL`, `x NOT IN (1, 2, NULL)` expands to `x != 1 AND x != 2 AND x != NULL`. Because `x != NULL` is `UNKNOWN`, the entire expression evaluates to `UNKNOWN`/`FALSE`.
- **Fix**: Use `NOT EXISTS` or append `WHERE dept_id IS NOT NULL` inside the inner subquery.

---

### Q12: 3-Level Deep Nested Subquery
**Question**: Retrieve all department names that employ staff who have placed orders for items costing over $500.00.

**Solution**:
```sql
SELECT dept_name 
FROM company_departments 
WHERE dept_id IN (
    SELECT dept_id 
    FROM company_employees 
    WHERE emp_id IN (
        SELECT emp_id 
        FROM customer_orders o
        JOIN store_inventory i ON o.item_id = i.item_id
        WHERE i.unit_cost > 500.00
    )
);
```
**Explanation**:
- Evaluates constraints sequentially across 3 nested query levels.

---

### Q13: Multi-Column Subquery Selection
**Question**: Find the highest paid employee in each department using multi-column subquery tuple matching `(dept_id, salary)`.

**Solution**:
```sql
SELECT emp_id, emp_name, dept_id, salary 
FROM company_employees 
WHERE (dept_id, salary) IN (
    SELECT dept_id, MAX(salary) 
    FROM company_employees 
    WHERE dept_id IS NOT NULL 
    GROUP BY dept_id
);
```
**Explanation**:
- Evaluates the pair `(dept_id, salary)` against the composite maximum salary tuples per department.

---

### Q14: Comparing Subquery Performance (`EXISTS` vs `IN`)
**Question**: When querying a large `orders` table (10M rows) to check if a `customer_id` exists, why is `EXISTS` generally more efficient than `IN`?

**Solution**:
- `IN` materializes the subquery's entire result set in memory before performing list scanning.
- `EXISTS` uses short-circuit evaluation, halting search execution immediately upon encountering the first matching record in the B-Tree index.

---

### Q15: Correlated Aggregate Thresholding
**Question**: Write a query to find inventory items whose selling price is higher than the average selling price of all OTHER items in the exact same category.

**Solution**:
```sql
SELECT i1.item_id, i1.item_name, i1.category, i1.selling_price 
FROM store_inventory i1
WHERE i1.selling_price > (
    SELECT AVG(i2.selling_price) 
    FROM store_inventory i2 
    WHERE i2.category = i1.category AND i2.item_id != i1.item_id
);
```
**Explanation**:
- Correlated subquery excludes the candidate row `i2.item_id != i1.item_id` when computing category average.

---

### Q16: Emulating ANY / ALL with Aggregates
**Question**: Re-write `WHERE salary > ALL (SELECT salary FROM company_employees WHERE dept_id = 2)` using standard aggregate functions without using `ALL`.

**Solution**:
```sql
SELECT emp_name, salary 
FROM company_employees 
WHERE salary > (
    SELECT MAX(salary) 
    FROM company_employees 
    WHERE dept_id = 2
);
```
**Explanation**:
- Being greater than `ALL` values in a set is logically equivalent to being strictly greater than the `MAX()` value of that set.
