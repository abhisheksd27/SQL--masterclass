# Module 11: Conditional Logic & Null Handling

## 1. Conditional Logic (`CASE` Expressions)
SQL provides the `CASE` expression to execute conditional `IF-THEN-ELSE` branching logic directly inside queries.

### A. Searched `CASE` Expression (Flexible Predicates):
Evaluates arbitrary Boolean search conditions sequentially:
```sql
SELECT product_name, price,
       CASE 
         WHEN price >= 1000.00 THEN 'Luxury'
         WHEN price >= 100.00  THEN 'Mid-Tier'
         WHEN price > 0.00     THEN 'Budget'
         ELSE 'Free / Unknown'
       END AS price_category
FROM product_catalog;
```

### B. Simple `CASE` Expression (Value Matching):
Matches a single expression against discrete literal values:
```sql
SELECT order_id, status_code,
       CASE status_code
         WHEN 1 THEN 'Pending'
         WHEN 2 THEN 'Processing'
         WHEN 3 THEN 'Shipped'
         WHEN 4 THEN 'Delivered'
         ELSE 'Unknown Status'
       END AS status_label
FROM orders;
```

---

## 2. NULL Handling Functions (`COALESCE`, `NULLIF`, `NVL`)

### A. `COALESCE(val1, val2, ..., valN)`:
Evaluates arguments in order and returns the **first non-null value**. Extremely useful for providing default fallback values for missing data.
```sql
-- Returns phone, or email if phone is NULL, or 'No Contact' if both are NULL:
SELECT COALESCE(phone, email, 'No Contact Info') FROM customers;
```

### B. `NULLIF(val1, val2)`:
Returns `NULL` if `val1 = val2`; otherwise returns `val1`. Used to prevent **Division by Zero** runtime errors:
```sql
-- Prevents division by zero when total_orders is 0:
SELECT total_revenue / NULLIF(total_orders, 0) AS avg_order_value FROM store_stats;
```

### C. Engine Specific Null Helpers:
- PostgreSQL / SQLite / ANSI: `COALESCE()`
- Oracle: `NVL(val, default)`
- MySQL: `IFNULL(val, default)`
- SQL Server: `ISNULL(val, default)`

---

## 3. Three-Valued Logic (3VL) Truth Tables

In SQL, every Boolean comparison evaluates to one of three truth values: `TRUE`, `FALSE`, or `UNKNOWN`.

| A | B | `A AND B` | `A OR B` | `NOT A` |
| :---: | :---: | :---: | :---: | :---: |
| `TRUE` | `UNKNOWN` | `UNKNOWN` | `TRUE` | `FALSE` |
| `FALSE` | `UNKNOWN` | `FALSE` | `UNKNOWN` | `TRUE` |
| `UNKNOWN` | `UNKNOWN` | `UNKNOWN` | `UNKNOWN` | `UNKNOWN` |

> [!IMPORTANT]
> **Filtering Rule**: The `WHERE` clause accepts rows **ONLY** if the condition evaluates strictly to `TRUE`. Rows evaluating to `FALSE` or `UNKNOWN` are excluded!

---

## 4. `GREATEST` and `LEAST` Functions

Returns the maximum or minimum value across a horizontal list of expressions (available in PostgreSQL, Oracle, MySQL, SQLite 3.32+):
```sql
SELECT product_name, 
       GREATEST(cost_a, cost_b, cost_c) AS max_vendor_cost,
       LEAST(cost_a, cost_b, cost_c) AS min_vendor_cost
FROM vendor_quotes;
```
