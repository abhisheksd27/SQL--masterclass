-- Module 05: Aggregation & Grouping - 20 Executable Example Scripts

-- Example 1: Total table row count using COUNT(*)
SELECT COUNT(*) AS total_sales_records FROM store_sales;

-- Example 2: Non-null column value counting using COUNT(column)
SELECT COUNT(commission) AS commission_records_count FROM store_sales;

-- Example 3: Unique distinct value counting using COUNT(DISTINCT)
SELECT COUNT(DISTINCT region) AS unique_regions, COUNT(DISTINCT sales_rep) AS unique_reps FROM store_sales;

-- Example 4: Summing numerical columns using SUM()
SELECT SUM(sale_amount) AS total_gross_sales FROM store_sales;

-- Example 5: Calculating average revenue using AVG()
SELECT AVG(sale_amount) AS average_sale_value FROM store_sales;

-- Example 6: Min and Max range bounds using MIN() and MAX()
SELECT MIN(sale_amount) AS min_sale, MAX(sale_amount) AS max_sale FROM store_sales;

-- Example 7: Basic GROUP BY on single dimension column
SELECT region, SUM(sale_amount) AS regional_total_sales FROM store_sales GROUP BY region;

-- Example 8: Multi-column GROUP BY across multiple dimensions
SELECT region, category, SUM(sale_amount) AS category_revenue FROM store_sales GROUP BY region, category;

-- Example 9: Combining aggregate metrics per group
SELECT store_name, COUNT(*) AS total_transactions, AVG(sale_amount) AS avg_ticket_size, SUM(sale_amount) AS store_revenue 
FROM store_sales 
GROUP BY store_name;

-- Example 10: Filtering groups using HAVING on aggregate values
SELECT region, SUM(sale_amount) AS total_sales 
FROM store_sales 
GROUP BY region 
HAVING SUM(sale_amount) > 3000.00;

-- Example 11: Combining WHERE (row filter) and HAVING (group filter)
SELECT category, AVG(sale_amount) AS avg_electronics_sales 
FROM store_sales 
WHERE sale_amount >= 500.00 
GROUP BY category 
HAVING AVG(sale_amount) > 1000.00;

-- Example 12: Sorting aggregated result sets
SELECT sales_rep, SUM(sale_amount) AS total_rep_sales 
FROM store_sales 
GROUP BY sales_rep 
ORDER BY total_rep_sales DESC;

-- Example 13: Handling NULL values inside AVG() explicit coalesce fallback
SELECT AVG(COALESCE(commission, 0.00)) AS avg_commission_all_reps FROM store_sales;

-- Example 14: Comparing COUNT(DISTINCT) versus total transaction count per rep
SELECT sales_rep, COUNT(*) AS tx_count, COUNT(DISTINCT category) AS categories_sold 
FROM store_sales 
GROUP BY sales_rep;

-- Example 15: Aggregate expressions with conditional logic (SUM + CASE)
SELECT region, 
       SUM(CASE WHEN category = 'Electronics' THEN sale_amount ELSE 0 END) AS electronics_revenue,
       SUM(CASE WHEN category = 'Furniture' THEN sale_amount ELSE 0 END) AS furniture_revenue
FROM store_sales 
GROUP BY region;

-- Example 16: Emulating ROLLUP grand totals using UNION ALL
SELECT region, store_name, SUM(sale_amount) AS revenue 
FROM store_sales 
GROUP BY region, store_name
UNION ALL
SELECT region, '--- REGION TOTAL ---', SUM(sale_amount) 
FROM store_sales 
GROUP BY region
ORDER BY region ASC, revenue DESC;

-- Example 17: Aggregating date components (Year/Month analysis)
SELECT STRFTIME('%Y-%m', sale_date) AS month, COUNT(*) AS total_sales_count, SUM(sale_amount) AS monthly_revenue 
FROM store_sales 
GROUP BY STRFTIME('%Y-%m', sale_date);

-- Example 18: Identifying top performing sales reps (HAVING + ORDER BY + LIMIT)
SELECT sales_rep, SUM(sale_amount) AS total_revenue 
FROM store_sales 
GROUP BY sales_rep 
HAVING SUM(sale_amount) >= 1000.00 
ORDER BY total_revenue DESC 
LIMIT 3;

-- Example 19: Finding stores with average commission rates above threshold
SELECT store_name, AVG(commission) AS avg_comm 
FROM store_sales 
WHERE commission IS NOT NULL 
GROUP BY store_name 
HAVING AVG(commission) > 100.00;

-- Example 20: Comprehensive summary report combining aggregates, grouping, and ordering
SELECT region, category, COUNT(*) AS txs, MIN(sale_amount) AS min_tx, MAX(sale_amount) AS max_tx, SUM(sale_amount) AS total_rev 
FROM store_sales 
GROUP BY region, category 
ORDER BY region ASC, total_rev DESC;
