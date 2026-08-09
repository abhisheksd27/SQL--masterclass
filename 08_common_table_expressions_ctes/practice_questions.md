# Module 08: Common Table Expressions (CTEs) - Practice Questions & Solutions

This document contains **16 practice questions** covering basic CTE syntax, multi-step chained CTEs, and recursive CTEs for hierarchical and series generation.

---

## 🟢 Basic Level Questions

### Q1: Simple CTE Projection
**Question**: Write a CTE named `high_sales` that filters all deals from `sales_pipeline` with a `deal_amount` over $50,000. Select `sales_rep` and `deal_amount` from the CTE.

**Solution**:
```sql
WITH high_sales AS (
    SELECT sales_rep, deal_amount 
    FROM sales_pipeline 
    WHERE deal_amount > 50000.00
)
SELECT sales_rep, deal_amount 
FROM high_sales;
```
**Explanation**:
- The `WITH high_sales AS (...)` block defines the named temporary query set; the outer query selects from it cleanly.

---

### Q2: Aggregation inside CTE
**Question**: Create a CTE that calculates total deal value per region. Select only regions where total deal value exceeds $100,000.00.

**Solution**:
```sql
WITH regional_deals AS (
    SELECT region, SUM(deal_amount) AS total_val 
    FROM sales_pipeline 
    GROUP BY region
)
SELECT region, total_val 
FROM regional_deals 
WHERE total_val > 100000.00;
```
**Explanation**:
- Performs aggregation inside the CTE, simplifying outer `WHERE` predicate logic.

---

### Q3: Generating Number Sequences via Recursive CTE
**Question**: Write a Recursive CTE to generate a sequence of integers from 1 to 10.

**Solution**:
```sql
WITH RECURSIVE numbers AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 
    FROM numbers 
    WHERE n < 10
)
SELECT n FROM numbers;
```
**Explanation**:
- Anchor member sets initial value `n = 1`; recursive member increments `n` until termination condition `n < 10` is met.

---

### Q4: Multi-Column Filtering CTE
**Question**: Write a CTE to isolate employees in `org_hierarchy` with salaries over $100,000.00, and join it back to `sales_pipeline`.

**Solution**:
```sql
WITH executives AS (
    SELECT emp_name, salary 
    FROM org_hierarchy 
    WHERE salary > 100000.00
)
SELECT e.emp_name, e.salary, s.deal_amount 
FROM executives e
JOIN sales_pipeline s ON e.emp_name = s.sales_rep;
```
**Explanation**:
- Demonstrates joining a CTE directly against an underlying database table.

---

### Q5: Simple Chained CTEs
**Question**: Write two chained CTEs: the first calculates total sales per rep, and the second filters for reps with totals over $50,000.00.

**Solution**:
```sql
WITH rep_totals AS (
    SELECT sales_rep, SUM(deal_amount) AS total_amount 
    FROM sales_pipeline 
    GROUP BY sales_rep
),
top_reps AS (
    SELECT sales_rep, total_amount 
    FROM rep_totals 
    WHERE total_amount > 50000.00
)
SELECT * FROM top_reps;
```
**Explanation**:
- Second CTE `top_reps` references the first CTE `rep_totals` sequentially.

---

## 🟡 Intermediate Level Questions

### Q6: Hierarchical Org Tree Depth Calculation
**Question**: Write a Recursive CTE to display every employee's name along with their organizational hierarchy level (CEO = Level 1).

**Solution**:
```sql
WITH RECURSIVE org_levels AS (
    SELECT emp_id, emp_name, manager_id, 1 AS level 
    FROM org_hierarchy 
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT e.emp_id, e.emp_name, e.manager_id, o.level + 1 
    FROM org_hierarchy e
    JOIN org_levels o ON e.manager_id = o.emp_id
)
SELECT level, emp_name FROM org_levels ORDER BY level ASC;
```
**Explanation**:
- Iteratively increments `level` as it traverses down parent-child manager relationships.

---

### Q7: Building Full Path Strings Recursively
**Question**: Write a Recursive CTE to build a breadcrumb string path showing the full management chain for every employee (e.g., `CEO Elizabeth -> VP Mark -> Director Tim`).

**Solution**:
```sql
WITH RECURSIVE chain_path AS (
    SELECT emp_id, emp_name, emp_name AS full_chain 
    FROM org_hierarchy 
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT e.emp_id, e.emp_name, (c.full_chain || ' -> ' || e.emp_name) 
    FROM org_hierarchy e
    JOIN chain_path c ON e.manager_id = c.emp_id
)
SELECT emp_id, full_chain FROM chain_path;
```
**Explanation**:
- Concatenates string path values across recursive depth traversals.

---

### Q8: Calculating Percentage Contribution via CTE
**Question**: Calculate what percentage of total company sales each sales representative contributed.

**Solution**:
```sql
WITH total_sales AS (
    SELECT SUM(deal_amount) AS grand_total FROM sales_pipeline WHERE stage = 'Closed Won'
),
rep_sales AS (
    SELECT sales_rep, SUM(deal_amount) AS rep_total FROM sales_pipeline WHERE stage = 'Closed Won' GROUP BY sales_rep
)
SELECT r.sales_rep, r.rep_total, 
       (r.rep_total / t.grand_total * 100.0) AS pct_share 
FROM rep_sales r
CROSS JOIN total_sales t;
```
**Explanation**:
- Cross joins individual representative totals with global company aggregate total CTE.

---

### Q9: Generating Date Series for Reporting
**Question**: Generate a complete list of 7 consecutive dates starting from `2026-08-01` using a Recursive CTE.

**Solution**:
```sql
WITH RECURSIVE calendar AS (
    SELECT DATE('2026-08-01') AS date_val
    UNION ALL
    SELECT DATE(date_val, '+1 day') 
    FROM calendar 
    WHERE date_val < '2026-08-07'
)
SELECT date_val FROM calendar;
```
**Explanation**:
- Uses SQLite date math functions inside recursive evaluation loop to generate calendar series.

---

### Q10: Using CTEs inside DML Updates
**Question**: Increase the salary by 10% for all employees who report directly or indirectly under `VP Mark` (emp_id = 2).

**Solution**:
```sql
WITH RECURSIVE mark_team AS (
    SELECT emp_id 
    FROM org_hierarchy 
    WHERE emp_id = 2
    
    UNION ALL
    
    SELECT e.emp_id 
    FROM org_hierarchy e
    JOIN mark_team m ON e.manager_id = m.emp_id
)
UPDATE org_hierarchy
SET salary = salary * 1.10
WHERE emp_id IN (SELECT emp_id FROM mark_team);
```
**Explanation**:
- Recursive CTE gathers all direct and indirect report IDs under manager ID 2; outer `UPDATE` modifies their salaries.

---

## 🔴 Advanced Level Questions

### Q11: CTE vs Temporary Table Performance Trade-offs
**Question**: Compare CTEs and Temporary Tables in terms of query optimizer scope, execution plan caching, and indexing capabilities.

**Solution**:
- **CTE (`WITH`)**: Syntactic shorthand scoped strictly to one query. Unindexed. Optimizer may inline it multiple times (in databases like PostgreSQL < v12 or SQLite).
- **Temporary Table (`CREATE TEMP TABLE`)**: Persists across multiple statements in a session. Can have custom B-Tree indexes created on it; ideal for heavy multi-step ETL processing.

---

### Q12: Detecting Cycles in Graph Networks via Recursive CTE
**Question**: How do you prevent infinite loops in Recursive CTEs when traversing data containing circular graph loops (e.g., A -> B -> C -> A)?

**Solution**:
- Track visited node IDs using an array or path string (e.g., `ARRAY[emp_id]`) and add a termination condition: `WHERE NOT (e.emp_id = ANY(path))` or `WHERE instr(path, e.emp_id) = 0`.

---

### Q13: Recursive Bill of Materials (BOM) Rollup
**Question**: Given a table `assembly_parts(parent_part_id, child_part_id, quantity)`, write a Recursive CTE to calculate the total quantity of raw components needed to build 1 unit of a top-level parent product.

**Solution**:
```sql
WITH RECURSIVE bom_tree AS (
    SELECT child_part_id, quantity AS total_qty 
    FROM assembly_parts 
    WHERE parent_part_id = 100 -- Top parent product
    
    UNION ALL
    
    SELECT a.child_part_id, (b.total_qty * a.quantity) 
    FROM assembly_parts a
    JOIN bom_tree b ON a.parent_part_id = b.child_part_id
)
SELECT child_part_id, SUM(total_qty) AS final_parts_needed 
FROM bom_tree 
GROUP BY child_part_id;
```
**Explanation**:
- Multiplies quantities down the assembly tree hierarchy recursively and aggregates totals at the leaf level.

---

### Q14: Finding Gaps in Sequential Ticket Numbers
**Question**: Write a Recursive CTE to find all missing sequence numbers between 1 and 20 that are NOT present in a `ticket_id` column.

**Solution**:
```sql
WITH RECURSIVE full_series AS (
    SELECT 1 AS seq_id
    UNION ALL
    SELECT seq_id + 1 FROM full_series WHERE seq_id < 20
)
SELECT s.seq_id AS missing_ticket_id 
FROM full_series s
LEFT JOIN sales_pipeline p ON s.seq_id = p.deal_id
WHERE p.deal_id IS NULL;
```
**Explanation**:
- Generates complete sequence series and performs an Anti-Join against target dataset to isolate missing gaps.

---

### Q15: Multi-Level Category Tree Aggregation
**Question**: Write a CTE query to summarize total sales revenue for top-level root categories including sales from all their descendant subcategories.

**Solution**:
```sql
WITH RECURSIVE cat_tree AS (
    SELECT category_id AS root_id, category_id AS current_id 
    FROM categories 
    WHERE parent_category_id IS NULL
    
    UNION ALL
    
    SELECT t.root_id, c.category_id 
    FROM categories c
    JOIN cat_tree t ON c.parent_category_id = t.current_id
)
SELECT t.root_id, SUM(p.unit_price * p.stock_quantity) AS inventory_value 
FROM cat_tree t
JOIN products p ON t.current_id = p.category_id
GROUP BY t.root_id;
```
**Explanation**:
- Maps every descendant category ID back to its ultimate root parent category ID before joining product inventory totals.

---

### Q16: CTE Materialization Control (PostgreSQL 12+)
**Question**: Explain the purpose of `WITH cte_name AS MATERIALIZED (...)` versus `WITH cte_name AS NOT MATERIALIZED (...)`.

**Solution**:
- `AS MATERIALIZED`: Forces the database engine to execute the CTE as an isolated temporary table buffer (prevents predicate pushdown).
- `AS NOT MATERIALIZED`: Directs the query optimizer to inline the CTE definition directly into the parent query, enabling joint index scans.
