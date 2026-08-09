# Module 04: DQL Advanced Filtering & Sorting - Practice Questions & Solutions

This document contains **16 practice questions** covering DQL predicate filtering, pattern matching, NULL comparisons, multi-column sorting, and pagination slicing.

---

## 🟢 Basic Level Questions

### Q1: Simple Price Range Filtering
**Question**: Write a query to find all products in `product_catalog` priced between $100.00 and $500.00 inclusive.

**Solution**:
```sql
SELECT product_name, price 
FROM product_catalog 
WHERE price BETWEEN 100.00 AND 500.00;
```
**Explanation**:
- `BETWEEN 100.00 AND 500.00` evaluates boundary conditions inclusively.

---

### Q2: Set Inclusion Predicate (`IN`)
**Question**: Select all products that belong to either `Electronics` or `Furniture` categories.

**Solution**:
```sql
SELECT product_name, category 
FROM product_catalog 
WHERE category IN ('Electronics', 'Furniture');
```
**Explanation**:
- `IN ('Electronics', 'Furniture')` matches row values against discrete literal set entries.

---

### Q3: Searching String Prefixes (`LIKE`)
**Question**: Find all products whose names start with the word `Pro`.

**Solution**:
```sql
SELECT product_name 
FROM product_catalog 
WHERE product_name LIKE 'Pro%';
```
**Explanation**:
- `'Pro%'` matches any string starting with 'Pro' followed by zero or more characters.

---

### Q4: Identifying Missing Data (`IS NULL`)
**Question**: Retrieve all products that do NOT have a price assigned (`price IS NULL`).

**Solution**:
```sql
SELECT product_name, brand 
FROM product_catalog 
WHERE price IS NULL;
```
**Explanation**:
- In SQL, comparing `price = NULL` returns `UNKNOWN`. `IS NULL` must be used to test for missing data.

---

### Q5: Simple Result Set Sorting
**Question**: List all products ordered from highest stock count to lowest.

**Solution**:
```sql
SELECT product_name, stock_count 
FROM product_catalog 
ORDER BY stock_count DESC;
```
**Explanation**:
- `ORDER BY stock_count DESC` sorts rows in descending numerical order.

---

## 🟡 Intermediate Level Questions

### Q6: Multi-Keyword Substring Search
**Question**: Find all products containing either `gaming` OR `audio` in their `tags` column.

**Solution**:
```sql
SELECT product_name, tags 
FROM product_catalog 
WHERE tags LIKE '%gaming%' OR tags LIKE '%audio%';
```
**Explanation**:
- Evaluates string inclusion independently across two `LIKE` clauses linked via `OR`.

---

### Q7: Logical Parenthetical Grouping
**Question**: Select all products manufactured by `TechCorp` that either have a rating over 4.5 OR cost less than $100.00.

**Solution**:
```sql
SELECT product_name, brand, price, rating 
FROM product_catalog 
WHERE brand = 'TechCorp' 
  AND (rating > 4.5 OR price < 100.00);
```
**Explanation**:
- Parentheses `()` enforce logical evaluation order, ensuring `brand = 'TechCorp'` applies to both sub-conditions.

---

### Q8: Out-of-Stock Item Filtering
**Question**: Retrieve all products where `stock_count = 0` OR `stock_count IS NULL`.

**Solution**:
```sql
SELECT product_name, stock_count 
FROM product_catalog 
WHERE stock_count = 0 OR stock_count IS NULL;
```
**Explanation**:
- Checks for both zero inventory numbers and uninitialized `NULL` stock values.

---

### Q9: Multi-Column Tie-Breaking Sort
**Question**: Sort all products by `brand` ascending; for products with the same brand, sort by `price` descending.

**Solution**:
```sql
SELECT brand, product_name, price 
FROM product_catalog 
WHERE price IS NOT NULL 
ORDER BY brand ASC, price DESC;
```
**Explanation**:
- Performs primary sort on `brand ASC` and breaks ties using `price DESC`.

---

### Q10: Calculating Page Offsets
**Question**: If a webpage displays 4 products per page, write the query to retrieve Page 3 of the products catalog ordered by `product_id`.

**Solution**:
```sql
SELECT product_id, product_name, price 
FROM product_catalog 
ORDER BY product_id ASC 
LIMIT 4 OFFSET 8;
```
**Explanation**:
- Page size = 4. Page 3 offset formula = `(Page - 1) * PageSize = (3 - 1) * 4 = 8`.

---

## 🔴 Advanced Level Questions

### Q11: Filtering Computed Discount Prices
**Question**: Find all products where the effective final price after applying `discount_pct` is strictly less than $200.00.

**Solution**:
```sql
SELECT product_name, price, discount_pct, 
       (price * (1 - discount_pct / 100.0)) AS final_price 
FROM product_catalog 
WHERE price IS NOT NULL 
  AND (price * (1 - discount_pct / 100.0)) < 200.00;
```
**Explanation**:
- Column aliases defined in `SELECT` cannot be referenced directly in `WHERE` due to SQL execution order. The mathematical expression must be repeated in `WHERE`.

---

### Q12: ESCAPE Clause for Literal Wildcard Searches
**Question**: How would you query a column `discount_code` to match literal values containing `10%`? Write the DQL query.

**Solution**:
```sql
SELECT product_name, tags 
FROM product_catalog 
WHERE tags LIKE '%10\%%' ESCAPE '\';
```
**Explanation**:
- The `ESCAPE '\'` clause defines `\` as an escape character, allowing `\%` to be treated as a literal percent sign rather than a wildcard.

---

### Q13: Custom Sorting Order using CASE
**Question**: Sort products so that `Electronics` items always appear first, followed by `Computers`, and all other categories last.

**Solution**:
```sql
SELECT category, product_name, price 
FROM product_catalog 
ORDER BY CASE 
    WHEN category = 'Electronics' THEN 1 
    WHEN category = 'Computers' THEN 2 
    ELSE 3 
END ASC, price DESC;
```
**Explanation**:
- An inline `CASE` expression assigns numerical priority values dynamically to control custom sort order.

---

### Q14: Predicate Pushdown & Index Optimization Insights
**Question**: Explain why writing `WHERE LOWER(brand) = 'techcorp'` might prevent the database engine from utilizing a standard B-Tree index on `brand`.

**Solution**:
- Wrapping an indexed column inside a scalar function (`LOWER(brand)`) hides the raw column values from the index tree. Unless a functional index exists (`CREATE INDEX idx_lower_brand ON table(LOWER(brand))`), the engine must perform a full table scan.

---

### Q15: NOT IN with NULL Pitfall Demonstration
**Question**: Explain why `WHERE price NOT IN (100.00, 200.00, NULL)` returns zero rows even if matching rows exist.

**Solution**:
- `x NOT IN (A, B, NULL)` expands to `x != A AND x != B AND x != NULL`.
- Because `x != NULL` evaluates to `UNKNOWN`, the entire `AND` chain evaluates to `UNKNOWN`/`FALSE`, matching no rows.

---

### Q16: Complex Top-N Per Filtering Rule
**Question**: Select the top 2 highest-rated products from `TechCorp` or `AudioPhonic` that have a non-zero stock count.

**Solution**:
```sql
SELECT brand, product_name, rating, stock_count 
FROM product_catalog 
WHERE brand IN ('TechCorp', 'AudioPhonic') 
  AND stock_count > 0 
ORDER BY rating DESC 
LIMIT 2;
```
**Explanation**:
- Filters by brand and inventory status before ordering by rating and slicing top 2 rows.
