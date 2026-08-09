# Module 09: Advanced Window Functions (Analytic Functions)

## 1. Overview of Window Functions
A **Window Function** performs calculations across a set of table rows that are related to the current query row. Unlike standard `GROUP BY` aggregate functions that collapse multiple input rows into a single summary row, **window functions retain individual row identities** while appending aggregated analytics columns to each row.

### Key Syntax Structure:
```sql
function_name([expression]) OVER (
    [PARTITION BY partition_column1, ...]
    [ORDER BY sort_column1 [ASC|DESC], ...]
    [ROWS|RANGE frame_specification]
)
```

- **`PARTITION BY`**: Divides the result set into independent data windows (analogous to `GROUP BY` buckets).
- **`ORDER BY`**: Defines the logical sequence of rows within each partition.
- **`FRAME CLAUSE`**: Restricts the range of rows evaluated within the current partition.

---

## 2. Categorization of Window Functions

### A. Ranking Functions:
- `ROW_NUMBER()`: Assigns a unique sequential integer (1, 2, 3...) to each row in the partition. Never produces ties.
- `RANK()`: Assigns sequential rank values. Produces ties for equal `ORDER BY` values and **skips subsequent rank numbers** (e.g., 1, 2, 2, 4).
- `DENSE_RANK()`: Produces ties for equal values but **does NOT skip rank numbers** (e.g., 1, 2, 2, 3).
- `NTILE(n)`: Divides partition rows into `n` roughly equal bucket numbers (1 to `n`).

### B. Value / Navigation Functions:
- `LAG(col, offset, default)`: Accesses column value from a row `offset` steps **before** the current row within partition.
- `LEAD(col, offset, default)`: Accesses column value from a row `offset` steps **after** the current row within partition.
- `FIRST_VALUE(col)`: Returns the first value in the window frame.
- `LAST_VALUE(col)`: Returns the last value in the window frame.
- `NTH_VALUE(col, n)`: Returns the $n$-th value in the window frame.

### C. Aggregate Window Functions:
Standard aggregate functions (`SUM()`, `AVG()`, `COUNT()`, `MIN()`, `MAX()`) evaluated over a window clause compute **running totals**, **moving averages**, and **cumulative stats**.

---

## 3. Window Frames (`ROWS` vs `RANGE`)

The frame specification sub-clause narrows the sliding window bounds relative to the current evaluation row:

```sql
ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW  -- Default when ORDER BY is present (Running Total)
ROWS BETWEEN 2 PRECEDING AND CURRENT ROW           -- 3-Row Moving Average
ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING -- Entire Partition Scope
```

- **`ROWS`**: Evaluates frame bounds based on physical row counts.
- **`RANGE`**: Evaluates frame bounds based on logical value ranges (duplicates in `ORDER BY` columns share identical frame boundaries).

---

## 4. Difference between `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`

| Value Set | `ROW_NUMBER()` | `RANK()` | `DENSE_RANK()` |
| :---: | :---: | :---: | :---: |
| $100$ | 1 | 1 | 1 |
| $90$ | 2 | 2 | 2 |
| $90$ | 3 | 2 | 2 |
| $80$ | 4 | 4 | 3 |
| $70$ | 5 | 5 | 4 |
