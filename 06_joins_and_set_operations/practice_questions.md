# Module 06: Joins & Set Operations - Practice Questions & Solutions

This document contains **16 practice questions** focused on relational joins (`INNER`, `LEFT`, `RIGHT`, `FULL`, `CROSS`, `SELF`) and set operations (`UNION`, `INTERSECT`, `EXCEPT`).

---

## 🟢 Basic Level Questions

### Q1: Simple INNER JOIN
**Question**: Write a query to list all order IDs alongside the corresponding customer's `full_name` and `email` for all completed orders.

**Solution**:
```sql
SELECT o.order_id, u.full_name, u.email, o.total_amount 
FROM orders o
INNER JOIN users u ON o.user_id = u.user_id
WHERE o.status = 'Completed';
```
**Explanation**:
- `INNER JOIN` matches `orders.user_id` with `users.user_id`; `WHERE` filters for completed status.

---

### Q2: Identifying Unmatched Records via LEFT JOIN
**Question**: Retrieve all users and their order IDs, ensuring users who have never placed an order are still included in the result.

**Solution**:
```sql
SELECT u.user_id, u.full_name, o.order_id 
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;
```
**Explanation**:
- `LEFT JOIN` preserves all left rows (`users`); users without orders display `NULL` for `order_id`.

---

### Q3: Set Operator Deduplication (`UNION`)
**Question**: Write a query to produce a deduplicated list of all email addresses stored in both `users` and `marketing_leads`.

**Solution**:
```sql
SELECT email FROM users
UNION
SELECT email FROM marketing_leads;
```
**Explanation**:
- `UNION` combines rows from both `SELECT` statements and automatically removes duplicate email strings.

---

### Q4: Combining Results with Duplicates (`UNION ALL`)
**Question**: Combine all email addresses from `users` and `marketing_leads` without eliminating duplicate entries.

**Solution**:
```sql
SELECT email FROM users
UNION ALL
SELECT email FROM marketing_leads;
```
**Explanation**:
- `UNION ALL` appends buffers directly without incurring sort/deduplication overhead.

---

### Q5: Products and Supplier Information
**Question**: List each product's `product_name`, `unit_price`, and its supplier's `supplier_name`. Include products even if they do not have an assigned supplier.

**Solution**:
```sql
SELECT p.product_name, p.unit_price, s.supplier_name 
FROM products p
LEFT JOIN suppliers s ON p.supplier_id = s.supplier_id;
```
**Explanation**:
- `LEFT JOIN` preserves unassigned prototype products (`supplier_id IS NULL`).

---

## 🟡 Intermediate Level Questions

### Q6: Anti-Join Pattern (Finding Customers with Zero Orders)
**Question**: Write an Anti-Join query to find the `full_name` and `email` of all registered users who have NEVER placed any order.

**Solution**:
```sql
SELECT u.user_id, u.full_name, u.email 
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;
```
**Explanation**:
- `LEFT JOIN` pairs users with orders; `WHERE o.order_id IS NULL` filters for users with zero matching orders.

---

### Q7: Self-Join for Category Hierarchies
**Question**: Query the `categories` table using a Self-Join to display each subcategory name alongside its parent category name.

**Solution**:
```sql
SELECT child.category_name AS subcategory, 
       parent.category_name AS parent_category 
FROM categories child
INNER JOIN categories parent ON child.parent_category_id = parent.category_id;
```
**Explanation**:
- Alias `child` represents subcategory rows; alias `parent` matches `parent_category_id` to `category_id`.

---

### Q8: Multi-Table Aggregation Join
**Question**: Calculate the total amount spent on orders by each user. Display `full_name`, `membership_tier`, and `total_spent`. Include users with 0 spending.

**Solution**:
```sql
SELECT u.user_id, u.full_name, u.membership_tier, 
       COALESCE(SUM(o.total_amount), 0.00) AS total_spent 
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name, u.membership_tier;
```
**Explanation**:
- `LEFT JOIN` ensures users with no orders are grouped; `COALESCE` converts `NULL` sum outputs to 0.00.

---

### Q9: Finding Common Contacts (`INTERSECT`)
**Question**: Find all email addresses that exist in BOTH the `users` table and the `marketing_leads` table.

**Solution**:
```sql
SELECT email FROM users
INTERSECT
SELECT email FROM marketing_leads;
```
**Explanation**:
- `INTERSECT` returns the mathematical intersection set of rows present in both queries.

---

### Q10: Difference Set Filtering (`EXCEPT`)
**Question**: Find all email addresses in `marketing_leads` that have NOT registered as accounts in `users`.

**Solution**:
```sql
SELECT email FROM marketing_leads
EXCEPT
SELECT email FROM users;
```
**Explanation**:
- `EXCEPT` subtracts the second query's set from the first query's set.

---

## 🔴 Advanced Level Questions

### Q11: Filtering in JOIN ON Clause vs WHERE Clause
**Question**: Explain the operational difference between these two queries:
Query A: `SELECT * FROM users u LEFT JOIN orders o ON u.user_id = o.user_id AND o.status = 'Completed';`
Query B: `SELECT * FROM users u LEFT JOIN orders o ON u.user_id = o.user_id WHERE o.status = 'Completed';`

**Solution**:
- **Query A**: Predicate `o.status = 'Completed'` is evaluated **during** the join. All users are preserved in output. Users without completed orders show `NULL` order columns.
- **Query B**: Predicate is evaluated **after** the join in `WHERE`. Filters out rows where `o.status` is `NULL`, effectively converting the `LEFT JOIN` into an `INNER JOIN`.

---

### Q12: Cartesian Product Combinations (`CROSS JOIN`)
**Question**: If table `users` contains 10 rows and table `products` contains 10 rows, how many total rows will `SELECT * FROM users CROSS JOIN products` produce? Explain when this is useful.

**Solution**:
- Total rows = `10 * 10 = 100` rows.
- Useful for matrix generation, generating grid data, catalog testing, and calculating all possible user-product recommendations.

---

### Q13: Semi-Join Optimization via EXISTS
**Question**: Write a Semi-Join query to find all suppliers who have at least one product purchased in an order. Ensure no duplicate supplier rows are returned.

**Solution**:
```sql
SELECT s.supplier_id, s.supplier_name 
FROM suppliers s
WHERE EXISTS (
    SELECT 1 
    FROM products p
    INNER JOIN order_items oi ON p.product_id = oi.product_id
    WHERE p.supplier_id = s.supplier_id
);
```
**Explanation**:
- `EXISTS` short-circuits as soon as the first match is found, eliminating row duplication without needing `DISTINCT` or `GROUP BY`.

---

### Q14: Emulating FULL OUTER JOIN in SQLite
**Question**: SQLite does not support native `FULL OUTER JOIN` syntax. Write the standard SQL query pattern to emulate a FULL OUTER JOIN between `users` and `orders`.

**Solution**:
```sql
SELECT u.full_name, o.order_id, o.total_amount 
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
UNION ALL
SELECT NULL AS full_name, o.order_id, o.total_amount 
FROM orders o
LEFT JOIN users u ON o.user_id = u.user_id
WHERE u.user_id IS NULL;
```
**Explanation**:
- Combines a standard `LEFT JOIN` (all users + matching orders) with an Anti-Join (orders with no matching user) using `UNION ALL`.

---

### Q15: Finding Products Sold Across Multiple Countries
**Question**: Find all products that have been supplied by suppliers located in 'USA' AND purchased by users in orders totaling over $1,000.00.

**Solution**:
```sql
SELECT DISTINCT p.product_name, s.supplier_name, s.country 
FROM products p
INNER JOIN suppliers s ON p.supplier_id = s.supplier_id
INNER JOIN order_items oi ON p.product_id = oi.product_id
INNER JOIN orders o ON oi.order_id = o.order_id
WHERE s.country = 'USA' AND o.total_amount > 1000.00;
```
**Explanation**:
- Joins 4 tables sequentially across relationships and applies compound `WHERE` criteria.

---

### Q16: Complex Non-Equi Join (Range Bucket Joins)
**Question**: Given a reference table `price_brackets (min_price, max_price, bracket_name)`, write a Non-Equi JOIN to map every product to its price bracket name.

**Solution**:
```sql
SELECT p.product_name, p.unit_price, 
       b.bracket_name 
FROM products p
INNER JOIN (
    SELECT 'Budget' AS bracket_name, 0.00 AS min_p, 50.00 AS max_p
    UNION ALL
    SELECT 'Mid-Range', 50.01, 300.00
    UNION ALL
    SELECT 'Premium', 300.01, 10000.00
) b ON p.unit_price BETWEEN b.min_p AND b.max_p;
```
**Explanation**:
- Uses non-equi join condition `ON p.unit_price BETWEEN b.min_p AND b.max_p` to map numeric column values to categorical text range buckets.
