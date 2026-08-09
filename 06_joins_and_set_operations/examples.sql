-- Module 06: Joins & Set Operations - 20 Executable Example Scripts

-- Example 1: Basic INNER JOIN between two tables (Users & Orders)
SELECT u.user_id, u.full_name, o.order_id, o.total_amount, o.order_date
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id;

-- Example 2: Multi-table INNER JOIN across 4 tables (Users -> Orders -> Order_Items -> Products)
SELECT u.full_name, o.order_id, p.product_name, oi.quantity, oi.unit_price, (oi.quantity * oi.unit_price) AS line_total
FROM users u
INNER JOIN orders o ON u.user_id = o.user_id
INNER JOIN order_items oi ON o.order_id = oi.order_id
INNER JOIN products p ON oi.product_id = p.product_id;

-- Example 3: LEFT OUTER JOIN showing all users regardless of order history
SELECT u.user_id, u.full_name, u.membership_tier, o.order_id, o.total_amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id;

-- Example 4: Anti-Join using LEFT JOIN + IS NULL (Users with NO orders)
SELECT u.user_id, u.full_name, u.email, u.membership_tier
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
WHERE o.order_id IS NULL;

-- Example 5: Emulating RIGHT OUTER JOIN using reversed LEFT JOIN (Orders without assigned users)
SELECT o.order_id, o.order_date, o.total_amount, u.full_name
FROM orders o
LEFT JOIN users u ON o.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Example 6: Emulating FULL OUTER JOIN using UNION ALL of LEFT JOIN and Anti-Join
SELECT u.full_name, u.email, o.order_id, o.total_amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
UNION ALL
SELECT NULL AS full_name, NULL AS email, o.order_id, o.total_amount
FROM orders o
LEFT JOIN users u ON o.user_id = u.user_id
WHERE u.user_id IS NULL;

-- Example 7: CROSS JOIN generating all possible user-product recommendation pairs
SELECT u.full_name, p.product_name, p.unit_price
FROM users u
CROSS JOIN products p
LIMIT 12;

-- Example 8: SELF JOIN on hierarchical table (Parent-Child Categories)
SELECT child.category_id, child.category_name AS subcategory, parent.category_name AS parent_category
FROM categories child
LEFT JOIN categories parent ON child.parent_category_id = parent.category_id;

-- Example 9: Joins with filtering predicates in the ON clause vs WHERE clause
SELECT u.full_name, o.order_id, o.total_amount
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id AND o.status = 'Completed';

-- Example 10: Aggregate calculations across joined tables
SELECT u.user_id, u.full_name, COUNT(o.order_id) AS total_orders, COALESCE(SUM(o.total_amount), 0.0) AS total_spent
FROM users u
LEFT JOIN orders o ON u.user_id = o.user_id
GROUP BY u.user_id, u.full_name;

-- Example 11: Joining tables with multiple join predicates
SELECT p.product_name, s.supplier_name, c.category_name
FROM products p
INNER JOIN suppliers s ON p.supplier_id = s.supplier_id
INNER JOIN categories c ON p.category_id = c.category_id;

-- Example 12: UNION - Combining user emails and marketing lead emails (Deduplicated)
SELECT full_name, email, 'Registered User' AS source_type FROM users
UNION
SELECT full_name, email, 'Marketing Lead' AS source_type FROM marketing_leads;

-- Example 13: UNION ALL - Combining emails preserving duplicate entries
SELECT email FROM users
UNION ALL
SELECT email FROM marketing_leads;

-- Example 14: INTERSECT - Finding contacts present in BOTH users and marketing_leads
SELECT email FROM users
INTERSECT
SELECT email FROM marketing_leads;

-- Example 15: EXCEPT - Finding registered users who were NEVER marketing leads
SELECT email FROM users
EXCEPT
SELECT email FROM marketing_leads;

-- Example 16: EXCEPT - Finding marketing leads who have NOT registered as users yet
SELECT email FROM marketing_leads
EXCEPT
SELECT email FROM users;

-- Example 17: Non-Equi JOIN matching products to price tier brackets
SELECT p.product_name, p.unit_price, 
       CASE 
         WHEN p.unit_price < 50 THEN 'Budget'
         WHEN p.unit_price BETWEEN 50 AND 300 THEN 'Mid-Range'
         ELSE 'Premium'
       END AS price_tier
FROM products p;

-- Example 18: Semi-Join using EXISTS operator
SELECT u.user_id, u.full_name, u.email
FROM users u
WHERE EXISTS (
    SELECT 1 FROM orders o WHERE o.user_id = u.user_id AND o.total_amount > 500.00
);

-- Example 19: Anti-Join using NOT EXISTS operator
SELECT p.product_id, p.product_name, p.unit_price
FROM products p
WHERE NOT EXISTS (
    SELECT 1 FROM order_items oi WHERE oi.product_id = p.product_id
);

-- Example 20: Complex multi-table reporting query joining users, orders, suppliers, and set filters
SELECT s.country AS supplier_country, COUNT(DISTINCT oi.order_id) AS total_orders_fulfilled, SUM(oi.quantity * oi.unit_price) AS gross_revenue
FROM order_items oi
INNER JOIN products p ON oi.product_id = p.product_id
INNER JOIN suppliers s ON p.supplier_id = s.supplier_id
GROUP BY s.country
ORDER BY gross_revenue DESC;
