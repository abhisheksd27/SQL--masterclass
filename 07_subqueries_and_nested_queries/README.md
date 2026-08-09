# Module 07: Subqueries & Nested Queries

## 1. Overview of Subqueries
A **Subquery** (or nested query) is an inner `SELECT` statement embedded inside an outer SQL query (`SELECT`, `INSERT`, `UPDATE`, or `DELETE`). Subqueries provide modular query structure, allowing dynamic scalar comparisons and set evaluation.

### Categories of Subqueries by Return Structure:
1. **Scalar Subqueries**: Returns a single value (1 row, 1 column). Can be used anywhere scalar values are expected (e.g., `WHERE price > (SELECT AVG(price) FROM products)`).
2. **Column Subqueries**: Returns a single column containing multiple rows (1D list). Used with `IN`, `ANY`, `ALL`, or `NOT IN`.
3. **Table Subqueries (Derived Tables)**: Returns multiple rows and multiple columns (2D table). Must be placed in the `FROM` or `JOIN` clause with a mandatory table alias.
4. **Row Subqueries**: Returns a single row with multiple columns (e.g., `WHERE (dept_id, role) = (SELECT dept_id, role FROM ...)`).

---

## 2. Correlated vs. Non-Correlated Subqueries

### Non-Correlated Subquery:
Executes **once** independently before the outer query runs. The outer query uses the subquery's constant output.
```sql
SELECT product_name, price 
FROM products 
WHERE price > (SELECT AVG(price) FROM products);
```

### Correlated Subquery:
References one or more columns from the **outer query**. The inner subquery is executed **repeatedly, once for every candidate row** processed by the outer query.
```sql
SELECT p1.product_name, p1.category_id, p1.price
FROM products p1
WHERE p1.price > (
    SELECT AVG(p2.price) 
    FROM products p2 
    WHERE p2.category_id = p1.category_id  -- Correlation condition
);
```

---

## 3. Subquery Predicates (`EXISTS`, `IN`, `ANY`, `ALL`)

### `EXISTS` vs `IN`:
- **`EXISTS`**: Tests for row existence. Returns `TRUE` as soon as the inner query finds its **first matching record** (short-circuit execution). Extremely fast for large datasets.
- **`IN`**: Materializes the entire subquery result list before comparing values.

> [!WARNING]
> **The `NOT IN` with `NULL` Trap**:
> If a subquery used inside `NOT IN` returns even a single `NULL` row value, **the outer query returns 0 rows**!
> Always prefer `NOT EXISTS` over `NOT IN` when subqueries might yield `NULL` values.

### `ANY` / `SOME` & `ALL` Operators:
- `x > ANY (SELECT ...)`: Returns `TRUE` if `x` is greater than **at least one** value returned by the subquery. (Equivalent to `x > MIN(...)`).
- `x > ALL (SELECT ...)`: Returns `TRUE` if `x` is greater than **every** value returned by the subquery. (Equivalent to `x > MAX(...)`).

---

## 4. Derived Tables (Subqueries in `FROM`)

When a subquery is placed in the `FROM` clause, it acts as a temporary inline view called a **Derived Table**.

```sql
SELECT summary.category_name, summary.avg_price
FROM (
    SELECT c.category_name, AVG(p.unit_price) AS avg_price
    FROM products p
    JOIN categories c ON p.category_id = c.category_id
    GROUP BY c.category_name
) AS summary
WHERE summary.avg_price > 100.00;
```
