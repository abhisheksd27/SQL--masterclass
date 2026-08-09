# Module 05: Aggregation & Grouping - Practice Questions & Solutions

This document contains **16 practice questions** focused on aggregate functions (`SUM`, `AVG`, `COUNT`), `GROUP BY` grouping dimensions, and `HAVING` group filtering rules.

---

## 🟢 Basic Level Questions

### Q1: Gross Total Sales Calculation
**Question**: Write a query to find the gross total sales revenue produced across all stores in `store_sales`.

**Solution**:
```sql
SELECT SUM(sale_amount) AS gross_total_revenue 
FROM store_sales;
```
**Explanation**:
- `SUM(sale_amount)` aggregates all rows into a single scalar sum total.

---

### Q2: Unique Representative Count
**Question**: Calculate how many distinct sales representatives are recorded in the `store_sales` table.

**Solution**:
```sql
SELECT COUNT(DISTINCT sales_rep) AS active_reps_count 
FROM store_sales;
```
**Explanation**:
- `COUNT(DISTINCT sales_rep)` deduplicates sales representative names before counting.

---

### Q3: Regional Revenue Breakdown
**Question**: Calculate total sales revenue grouped by `region`.

**Solution**:
```sql
SELECT region, SUM(sale_amount) AS regional_revenue 
FROM store_sales 
GROUP BY region;
```
**Explanation**:
- `GROUP BY region` partitions the table into distinct regional buckets and computes the sum for each.

---

### Q4: Average Ticket Size by Category
**Question**: Find the average sale amount for each product `category`.

**Solution**:
```sql
SELECT category, AVG(sale_amount) AS avg_sale_price 
FROM store_sales 
GROUP BY category;
```
**Explanation**:
- `AVG(sale_amount)` computes the mean sales price per category group.

---

### Q5: Counting Transactions per Store
**Question**: List all stores along with the total number of transaction records recorded for each store.

**Solution**:
```sql
SELECT store_name, COUNT(*) AS total_transactions 
FROM store_sales 
GROUP BY store_name;
```
**Explanation**:
- `COUNT(*)` counts the row instances belonging to each store bucket.

---

## 🟡 Intermediate Level Questions

### Q6: Multi-Level Grouping (Region & Store)
**Question**: Write a query to display total sales and total commission paid, broken down by `region` and `store_name`.

**Solution**:
```sql
SELECT region, store_name, 
       SUM(sale_amount) AS total_sales, 
       SUM(COALESCE(commission, 0)) AS total_commission 
FROM store_sales 
GROUP BY region, store_name;
```
**Explanation**:
- Groups rows by the composite pair `(region, store_name)`; `COALESCE` converts missing `NULL` commissions to 0.00.

---

### Q7: Filtering Grouped Results with HAVING
**Question**: Find all product categories whose total sales revenue exceeds $3,000.00.

**Solution**:
```sql
SELECT category, SUM(sale_amount) AS category_revenue 
FROM store_sales 
GROUP BY category 
HAVING SUM(sale_amount) > 3000.00;
```
**Explanation**:
- `HAVING SUM(sale_amount) > 3000.00` filters out summary groups after aggregation completes.

---

### Q8: Combining WHERE and HAVING
**Question**: Calculate the total sales for each region considering ONLY transactions where `sale_amount >= 500.00`. Exclude regions whose total filtered sales are below $2,000.00.

**Solution**:
```sql
SELECT region, SUM(sale_amount) AS high_ticket_revenue 
FROM store_sales 
WHERE sale_amount >= 500.00 
GROUP BY region 
HAVING SUM(sale_amount) >= 2000.00;
```
**Explanation**:
- `WHERE` filters out transactions below $500 before grouping; `HAVING` filters regions whose total remaining sum is under $2,000.

---

### Q9: Pivoting Sales via Conditional Aggregation
**Question**: Write a single query to display each `sales_rep` along with their total sales in `Electronics` and total sales in `Furniture` as separate columns.

**Solution**:
```sql
SELECT sales_rep, 
       SUM(CASE WHEN category = 'Electronics' THEN sale_amount ELSE 0 END) AS electronics_sales,
       SUM(CASE WHEN category = 'Furniture' THEN sale_amount ELSE 0 END) AS furniture_sales 
FROM store_sales 
GROUP BY sales_rep;
```
**Explanation**:
- Evaluates `CASE` inside `SUM()` to pivot row attributes into distinct metric columns.

---

### Q10: Top Performing Sales Representatives
**Question**: Retrieve the top 2 sales reps by total commission earned.

**Solution**:
```sql
SELECT sales_rep, SUM(commission) AS total_commission 
FROM store_sales 
WHERE commission IS NOT NULL 
GROUP BY sales_rep 
ORDER BY total_commission DESC 
LIMIT 2;
```
**Explanation**:
- Groups by sales rep, sums valid commissions, sorts descending, and returns top 2.

---

## 🔴 Advanced Level Questions

### Q11: Explaining COUNT(*) vs COUNT(column)
**Question**: Given a table with 5 rows where column `commission` has values `[100, 200, NULL, 50, NULL]`, explain the output of `COUNT(*)`, `COUNT(commission)`, and `AVG(commission)`.

**Solution**:
- `COUNT(*)` = **5** (counts total row tuples).
- `COUNT(commission)` = **3** (ignores 2 NULLs).
- `AVG(commission)` = **116.67** (computes `(100 + 200 + 50) / 3 = 350 / 3`).

---

### Q12: Finding Categories Sold Across All Regions
**Question**: Find all product categories that have sales records in EVERY region present in the dataset.

**Solution**:
```sql
SELECT category 
FROM store_sales 
GROUP BY category 
HAVING COUNT(DISTINCT region) = (SELECT COUNT(DISTINCT region) FROM store_sales);
```
**Explanation**:
- Compares distinct region count per category against total distinct regions in the table.

---

### Q13: Identifying Groups with Outlier Transactions
**Question**: Find all sales representatives whose maximum single sale is at least 3 times greater than their minimum single sale.

**Solution**:
```sql
SELECT sales_rep, MIN(sale_amount) AS min_sale, MAX(sale_amount) AS max_sale 
FROM store_sales 
GROUP BY sales_rep 
HAVING MAX(sale_amount) >= 3 * MIN(sale_amount);
```
**Explanation**:
- Evaluates aggregate ratio predicate `MAX(sale_amount) >= 3 * MIN(sale_amount)` in `HAVING`.

---

### Q14: ROLLUP Hierarchical Summarization Theory
**Question**: What total rows are produced by `GROUP BY ROLLUP (region, store_name)` for 2 regions containing 2 stores each?

**Solution**:
- 4 detailed store rows `(region, store_name)`
- 2 regional sub-total rows `(region, NULL)`
- 1 grand total row `(NULL, NULL)`
- Total = **7 summary rows**.

---

### Q15: Grouping by Date Intervals
**Question**: Calculate total revenue generated on weekends (Saturday/Sunday) versus weekdays.

**Solution**:
```sql
SELECT CASE 
         WHEN STRFTIME('%w', sale_date) IN ('0', '6') THEN 'Weekend'
         ELSE 'Weekday'
       END AS day_type,
       SUM(sale_amount) AS total_revenue 
FROM store_sales 
GROUP BY CASE 
           WHEN STRFTIME('%w', sale_date) IN ('0', '6') THEN 'Weekend'
           ELSE 'Weekday'
         END;
```
**Explanation**:
- `STRFTIME('%w')` returns day of week (0=Sunday, 6=Saturday), allowing conditional grouping by day type.

---

### Q16: Calculating Commission Rate Percentages
**Question**: For each sales rep, calculate their effective total commission rate percentage: `(SUM(commission) / SUM(sale_amount)) * 100.0`.

**Solution**:
```sql
SELECT sales_rep, 
       SUM(sale_amount) AS gross_sales, 
       SUM(commission) AS gross_commission,
       (SUM(commission) / SUM(sale_amount) * 100.0) AS effective_commission_pct 
FROM store_sales 
WHERE commission IS NOT NULL 
GROUP BY sales_rep;
```
**Explanation**:
- Computes aggregated ratio across grouped tuples for each representative.
