# Module 08: Common Table Expressions (CTEs) & Recursive Queries

## 1. Overview of Common Table Expressions (CTEs)
A **Common Table Expression (CTE)** is a named, temporary result set defined within the execution scope of a single `SELECT`, `INSERT`, `UPDATE`, or `DELETE` statement using the `WITH` clause.

### Why Use CTEs over Subqueries?
1. **Readability & Maintainability**: Breaks down complex multi-step queries into clean, sequential logical blocks.
2. **Reusability**: A single CTE defined once in a `WITH` clause can be referenced multiple times within the outer query.
3. **Recursive Capabilities**: Enables recursive algorithms to traverse organizational hierarchies, bill-of-materials trees, and graph network structures.

---

## 2. Basic & Chained CTE Syntax

### Basic CTE Syntax:
```sql
WITH regional_sales AS (
    SELECT region, SUM(sale_amount) AS total_sales
    FROM store_sales
    GROUP BY region
)
SELECT region, total_sales
FROM regional_sales
WHERE total_sales > 5000.00;
```

### Chained CTEs (Multiple CTEs):
Multiple CTE blocks can be defined sequentially, separated by commas. Each subsequent CTE can reference any previously defined CTE.
```sql
WITH customer_totals AS (
    SELECT customer_id, SUM(order_total) AS total_spent
    FROM orders
    GROUP BY customer_id
),
vip_customers AS (
    SELECT customer_id
    FROM customer_totals
    WHERE total_spent > 10000.00
)
SELECT c.first_name, c.email
FROM customers c
JOIN vip_customers v ON c.customer_id = v.customer_id;
```

---

## 3. Recursive CTE Mechanics

A **Recursive CTE** references its own CTE name within its definition. It is essential for querying hierarchical or graph-structured data (e.g., employee manager trees, file systems, category trees).

### Anatomy of a Recursive CTE:

```sql
WITH RECURSIVE cte_name AS (
    -- 1. ANCHOR MEMBER (Initial base query seed)
    SELECT id, name, manager_id, 1 AS level
    FROM employees
    WHERE manager_id IS NULL

    UNION ALL

    -- 2. RECURSIVE MEMBER (Iteratively joins CTE to underlying table)
    SELECT e.id, e.name, e.manager_id, r.level + 1
    FROM employees e
    INNER JOIN cte_name r ON e.manager_id = r.id
)
-- 3. OUTER QUERY
SELECT * FROM cte_name;
```

### How Recursive Execution Works:
1. **Step 1**: Execute the **Anchor Member** to form result set $R_0$.
2. **Step 2**: Execute the **Recursive Member** using $R_i$ as input to produce $R_{i+1}$.
3. **Step 3**: Repeat Step 2 until the recursive member returns **0 rows** (termination condition).
4. **Step 4**: Combine all intermediate sets $R_0 \cup R_1 \cup \dots \cup R_n$ using `UNION ALL`.

---

## 4. CTE vs. Subquery vs. Temporary Table Comparison

| Feature | Subquery / Derived Table | CTE (`WITH`) | Temporary Table (`CREATE TEMP TABLE`) |
| :--- | :--- | :--- | :--- |
| **Scope** | Single statement clause | Single statement | Entire database session |
| **Reusability** | Must duplicate code | Reusable within same query | Reusable across queries |
| **Recursion** | Not supported | Supported (`WITH RECURSIVE`) | Manual loop required |
| **Indexing** | No | No (usually unindexed) | Yes (Can add indexes) |
| **Readability** | Poor (nested bottom-up) | Excellent (top-down logical flow) | Moderate |
