# Module 04: Data Query Language (DQL) - Advanced Filtering & Sorting

## 1. DQL Foundations & Logical Processing Order
Data Query Language (DQL) consists of the `SELECT` statement and its associated filtering clauses. While written starting with `SELECT`, the database engine processes queries in the following logical sequence:

```
1. FROM        (Source tables & JOINs)
2. WHERE       (Row-level filtering predicates)
3. GROUP BY    (Summary bucket aggregation)
4. HAVING      (Group-level filtering predicates)
5. SELECT      (Column projections, expressions, aliases)
6. DISTINCT    (Row deduplication)
7. ORDER BY    (Sorting result set)
8. LIMIT/OFFSET(Row slicing / pagination)
```

---

## 2. Predicates & Operators in `WHERE`

### A. Comparison Operators:
`=`, `!=` (or `<>`), `>`, `<`, `>=`, `<=`

### B. Logical Operators & Precedence:
- `AND`: Evaluates to `TRUE` if both conditions are true. Highest logical operator precedence.
- `OR`: Evaluates to `TRUE` if either condition is true. Lower precedence than `AND`.
- `NOT`: Negates a boolean expression.

> [!IMPORTANT]
> **Operator Precedence Pitfall**:
> Query `WHERE status = 'ACTIVE' OR dept = 1 AND salary > 50000` is evaluated as:
> `WHERE status = 'ACTIVE' OR (dept = 1 AND salary > 50000)`.
> Always use parentheses `()` to clarify intended logic!

### C. Range Filtering (`BETWEEN ... AND`):
Checks if a value falls inclusively within a range:
```sql
SELECT product_name, price 
FROM products 
WHERE price BETWEEN 10.00 AND 50.00;
```
*(Equivalent to `price >= 10.00 AND price <= 50.00`)*

### D. List Set Matching (`IN` / `NOT IN`):
Matches a value against a discrete list of literals or subquery results:
```sql
SELECT * FROM customers WHERE state IN ('NY', 'CA', 'TX');
```

---

## 3. Pattern Matching with Wildcards (`LIKE` & `GLOB`)

`LIKE` performs pattern matching against string columns using wildcard characters:

- `%` (Percent sign): Matches zero, one, or multiple characters.
- `_` (Underscore): Matches exactly one character.

### Examples:
- `'A%'`: Strings starting with 'A' (e.g., 'Alice', 'Apple').
- `'%son'`: Strings ending with 'son' (e.g., 'Jackson', 'Wilson').
- `'%or%'`: Strings containing 'or' anywhere.
- `'J_ne'`: 4-letter strings starting with J and ending in ne (e.g., 'Jane', 'June').

### Escaping Wildcards:
To search for literal `%` or `_` characters:
```sql
SELECT * FROM promotions WHERE promo_code LIKE '%\_OFF%' ESCAPE '\';
```

---

## 4. Three-Valued Logic & `NULL` Handling

In SQL, `NULL` represents missing, unknown, or inapplicable data. Standard equality operators (`=`, `!=`) return `UNKNOWN` when compared against `NULL`.

- `5 = NULL`  -->  `UNKNOWN` (treated as `FALSE` in `WHERE`)
- `NULL = NULL`  -->  `UNKNOWN`

### Correct Operators for NULL:
- `IS NULL`: Evaluates to `TRUE` if value is missing.
- `IS NOT NULL`: Evaluates to `TRUE` if value is present.
- `IS DISTINCT FROM`: Null-safe comparison operator available in standard ANSI SQL / PostgreSQL.

---

## 5. Sorting Mechanics (`ORDER BY`)

- **ASC / DESC**: Default sort direction is ascending (`ASC`).
- **Multi-Column Sorting**: Sorts by first column; ties broken by second column.
- **NULL Slicing**: ANSI SQL allows `NULLS FIRST` or `NULLS LAST`:
```sql
SELECT name, manager_id 
FROM employees 
ORDER BY manager_id ASC NULLS LAST;
```

---

## 6. Pagination (`LIMIT`, `OFFSET`, `FETCH FIRST`)

Restricts the size and slice of output rows:
- **SQLite / PostgreSQL / MySQL**: `LIMIT 10 OFFSET 20` (Fetches page 3 of size 10).
- **ANSI SQL Standard / T-SQL / Oracle**:
```sql
SELECT * FROM products 
ORDER BY price DESC 
OFFSET 20 ROWS FETCH NEXT 10 ROWS ONLY;
```
