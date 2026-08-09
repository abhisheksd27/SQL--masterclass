-- Module 04: DQL Advanced Filtering & Sorting - 20 Executable Example Scripts

-- Example 1: Basic WHERE clause using numeric inequality
SELECT product_name, price FROM product_catalog WHERE price > 200.00;

-- Example 2: Filtering using string equality predicate
SELECT product_name, brand, price FROM product_catalog WHERE category = 'Electronics';

-- Example 3: Range filtering using BETWEEN AND operator
SELECT product_name, price FROM product_catalog WHERE price BETWEEN 50.00 AND 300.00;

-- Example 4: Discrete set matching using IN operator
SELECT product_name, category, price FROM product_catalog WHERE category IN ('Electronics', 'Furniture');

-- Example 5: Inverted set matching using NOT IN operator
SELECT product_name, category FROM product_catalog WHERE category NOT IN ('Apparel', 'Outdoors');

-- Example 6: Prefix pattern matching using LIKE wildcard (%)
SELECT product_name, category FROM product_catalog WHERE product_name LIKE 'Wireless%';

-- Example 7: Suffix pattern matching using LIKE wildcard (%)
SELECT product_name, category FROM product_catalog WHERE product_name LIKE '%Chair';

-- Example 8: Substring pattern matching using LIKE wildcard (%...%)
SELECT product_name, tags FROM product_catalog WHERE tags LIKE '%gaming%';

-- Example 9: Single-character wildcard matching (_)
SELECT product_name, brand FROM product_catalog WHERE brand LIKE 'SportFi_';

-- Example 10: Identifying NULL values using IS NULL
SELECT product_name, price FROM product_catalog WHERE price IS NULL;

-- Example 11: Identifying populated values using IS NOT NULL
SELECT product_name, price FROM product_catalog WHERE price IS NOT NULL;

-- Example 12: Combining AND / OR with explicit parenthetical grouping
SELECT product_name, category, price 
FROM product_catalog 
WHERE (category = 'Electronics' OR category = 'Computers') AND price < 150.00;

-- Example 13: Sorting by single column in Descending order
SELECT product_name, rating FROM product_catalog ORDER BY rating DESC;

-- Example 14: Multi-column sorting (Category ASC, Price DESC)
SELECT category, product_name, price 
FROM product_catalog 
WHERE price IS NOT NULL 
ORDER BY category ASC, price DESC;

-- Example 15: Sorting with NULL values handled (NULLS LAST emulation in SQLite)
SELECT product_name, price 
FROM product_catalog 
ORDER BY CASE WHEN price IS NULL THEN 1 ELSE 0 END, price ASC;

-- Example 16: Restricting result set size using LIMIT
SELECT product_name, price, rating FROM product_catalog WHERE price IS NOT NULL ORDER BY price DESC LIMIT 3;

-- Example 17: Implementing query pagination (Page 2, Size 3)
SELECT product_name, price FROM product_catalog WHERE price IS NOT NULL ORDER BY price DESC LIMIT 3 OFFSET 3;

-- Example 18: Evaluating computed expressions in WHERE clause
SELECT product_name, price, discount_pct, (price * (1.0 - discount_pct / 100.0)) AS discounted_price 
FROM product_catalog 
WHERE price IS NOT NULL AND (price * (1.0 - discount_pct / 100.0)) < 100.00;

-- Example 19: Negating complex conditions using NOT
SELECT product_name, stock_count FROM product_catalog WHERE NOT (stock_count > 0 AND discount_pct > 0);

-- Example 20: Comprehensive query using WHERE, LIKE, IN, ORDER BY, and LIMIT
SELECT product_name, brand, price, rating 
FROM product_catalog 
WHERE brand IN ('TechCorp', 'AudioPhonic') 
  AND price IS NOT NULL 
  AND rating >= 4.0 
ORDER BY rating DESC, price ASC 
LIMIT 5;
