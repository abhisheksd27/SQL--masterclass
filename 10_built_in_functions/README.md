# Module 10: Built-in Functions & Data Formatting

## 1. Overview of Built-in Functions
Relational database engines provide an extensive suite of built-in functions designed for string manipulation, mathematical transformations, date/time processing, and type conversions.

---

## 2. String Manipulation Functions

| Function | Standard Syntax | Description | Example Output |
| :--- | :--- | :--- | :--- |
| **Concatenation** | `CONCAT(a, b)` or `a \|\| b` | Combines two or more text strings | `'John' \|\| ' ' \|\| 'Doe'` -> `'John Doe'` |
| **Substring** | `SUBSTR(str, start, len)` | Extracts characters from string starting at 1-based index | `SUBSTR('Database', 1, 4)` -> `'Data'` |
| **Length** | `LENGTH(str)` | Returns character count of string | `LENGTH('SQL')` -> `3` |
| **Case Conversion** | `LOWER(str)` / `UPPER(str)` | Converts text case | `LOWER('SQL')` -> `'sql'` |
| **Trimming** | `TRIM(str)` / `LTRIM` / `RTRIM` | Removes leading and trailing whitespace | `TRIM('  text  ')` -> `'text'` |
| **Replacement** | `REPLACE(str, search, rep)` | Replaces occurrences of substring | `REPLACE('A-B', '-', ':')` -> `'A:B'` |
| **Position Search** | `INSTR(str, search)` / `POSITION` | Returns 1-based index of substring match | `INSTR('Hello', 'e')` -> `2` |

---

## 3. Mathematical & Numeric Functions

- **`ROUND(val, decimals)`**: Rounds a number to specified decimal places. (`ROUND(12.3456, 2)` -> `12.35`).
- **`CEIL(val)` / `CEILING`**: Returns smallest integer greater than or equal to value. (`CEIL(4.1)` -> `5`).
- **`FLOOR(val)`**: Returns largest integer less than or equal to value. (`FLOOR(4.9)` -> `4`).
- **`ABS(val)`**: Returns absolute non-negative magnitude. (`ABS(-15)` -> `15`).
- **`MOD(n, m)` / `n % m`**: Computes remainder of division. (`MOD(10, 3)` -> `1`).
- **`POWER(base, exp)`**: Computes base raised to power exponent. (`POWER(2, 3)` -> `8.0`).

---

## 4. Date & Time Functions across SQL Dialects

Handling temporal data requires understanding database engine dialect differences:

| Operation | ANSI SQL / PostgreSQL | SQLite | MySQL | SQL Server (T-SQL) |
| :--- | :--- | :--- | :--- | :--- |
| **Current Timestamp** | `CURRENT_TIMESTAMP` | `CURRENT_TIMESTAMP` | `NOW()` | `GETDATE()` |
| **Extract Year/Month** | `EXTRACT(YEAR FROM dt)` | `STRFTIME('%Y', dt)` | `YEAR(dt)` | `YEAR(dt)` |
| **Date Addition** | `dt + INTERVAL '7 days'` | `DATE(dt, '+7 days')` | `DATE_ADD(dt, INTERVAL 7 DAY)` | `DATEADD(day, 7, dt)` |
| **Date Difference** | `dt2 - dt1` | `JULIANDAY(dt2) - JULIANDAY(dt1)` | `DATEDIFF(dt2, dt1)` | `DATEDIFF(day, dt1, dt2)` |
| **Date Truncation** | `DATE_TRUNC('month', dt)` | `DATE(dt, 'start of month')` | `DATE_FORMAT(dt, '%Y-%m-01')` | `DATETRUNC(month, dt)` |

---

## 5. Type Casting & Conversion (`CAST` / `COALESCE`)

- **ANSI Standard `CAST` Syntax**: Converts data types explicitly:
  ```sql
  SELECT CAST('123' AS INTEGER), CAST(12.89 AS INT);
  ```
- **PostgreSQL Shorthand `::`**: `SELECT '123'::INTEGER;`
- **String Formatting**: Converting numbers/dates into formatted text (`TO_CHAR()` in Oracle/Postgres, `FORMAT()` in SQL Server).
