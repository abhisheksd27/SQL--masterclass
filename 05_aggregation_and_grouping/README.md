# Module 05: Aggregation & Grouping (`GROUP BY` & `HAVING`)

## 1. Overview of Aggregate Functions
Aggregate functions collapse multiple input rows into a single summary output value. They form the backbone of business intelligence and analytics reporting.

### Standard Aggregate Functions:
- `COUNT(*)`: Counts all matching rows (including `NULL` values and duplicate rows).
- `COUNT(column)`: Counts non-null entries in `column`.
- `COUNT(DISTINCT column)`: Counts unique non-null entries in `column`.
- `SUM(column)`: Calculates total sum of numeric values (ignores `NULL`s).
- `AVG(column)`: Calculates arithmetic mean of non-null numeric values (`SUM / COUNT(column)`).
- `MIN(column)`: Finds minimum value (numbers, text alphabetically, dates chronologically).
- `MAX(column)`: Finds maximum value.

> [!IMPORTANT]
> **NULL Handling in Aggregates**:
> Aggregate functions (except `COUNT(*)`) silently **ignore `NULL` values**.
> If a column has values `[10, 20, NULL]`, `AVG()` returns `(10 + 20) / 2 = 15.0`, **NOT** `10.0`.

---

## 2. Grouping Rows (`GROUP BY`)

The `GROUP BY` clause divides a table's rows into distinct summary buckets based on common values in one or more specified columns.

```sql
SELECT department_id, COUNT(*) AS emp_count, AVG(salary) AS avg_salary
FROM employees
GROUP BY department_id;
```

### Mandatory Rule of `GROUP BY`:
Every column listed in the `SELECT` projection list **MUST** either be:
1. Enclosed inside an aggregate function (`SUM()`, `AVG()`, `COUNT()`), OR
2. Explicitly listed in the `GROUP BY` clause.

*Violating this rule raises an "invalid in SELECT list because it is not contained in either an aggregate function or the GROUP BY clause" error in ANSI SQL / PostgreSQL / SQL Server.*

---

## 3. Group Filtering (`HAVING` vs `WHERE`)

Understanding the distinction between `WHERE` and `HAVING` is crucial:

| Aspect | `WHERE` Clause | `HAVING` Clause |
| :--- | :--- | :--- |
| **Execution Phase** | Runs BEFORE `GROUP BY` (Filters individual rows) | Runs AFTER `GROUP BY` (Filters summary groups) |
| **Allowed Expressions** | Individual column comparisons | Aggregate functions (`SUM()`, `COUNT()`, `AVG()`) |
| **Performance Impact** | Reduces dataset early (fast) | Operates on grouped summary rows |

```sql
SELECT category, COUNT(*) AS product_count, AVG(price) AS avg_price
FROM product_catalog
WHERE stock_count > 0          -- Filter rows BEFORE grouping
GROUP BY category
HAVING AVG(price) > 100.00;    -- Filter aggregated groups AFTER grouping
```

---

## 4. Advanced Grouping Extensions (`GROUPING SETS`, `CUBE`, `ROLLUP`)

In enterprise data warehousing (PostgreSQL, Oracle, SQL Server, Snowflake), grouping extensions allow generating multi-level sub-totals and grand totals in a single query pass.

### A. `ROLLUP`:
Generates hierarchical sub-totals along a linear dimension path (e.g., Year -> Quarter -> Month -> Total).
```sql
SELECT region, store, SUM(sales) 
FROM sales_data 
GROUP BY ROLLUP (region, store);
```

### B. `CUBE`:
Generates all possible cross-tabulation combinations of sub-totals for selected dimensions.

### C. `GROUPING SETS`:
Explicitly specifies exact combination sets of dimensions to aggregate.
