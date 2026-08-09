-- Module 08: Common Table Expressions (CTEs) - 20 Executable Example Scripts

-- Example 1: Simple non-recursive CTE filtering high earners
WITH high_earners AS (
    SELECT emp_id, emp_name, salary 
    FROM org_hierarchy 
    WHERE salary >= 120000.00
)
SELECT emp_name, salary FROM high_earners ORDER BY salary DESC;

-- Example 2: CTE performing aggregate calculations
WITH sales_by_rep AS (
    SELECT sales_rep, SUM(deal_amount) AS total_deals, COUNT(*) AS deal_count
    FROM sales_pipeline
    WHERE stage = 'Closed Won'
    GROUP BY sales_rep
)
SELECT sales_rep, total_deals, deal_count FROM sales_by_rep WHERE total_deals > 50000;

-- Example 3: Multiple chained CTEs (sequential data processing)
WITH closed_won_deals AS (
    SELECT sales_rep, region, deal_amount
    FROM sales_pipeline
    WHERE stage = 'Closed Won'
),
regional_summary AS (
    SELECT region, SUM(deal_amount) AS total_revenue
    FROM closed_won_deals
    GROUP BY region
)
SELECT region, total_revenue FROM regional_summary ORDER BY total_revenue DESC;

-- Example 4: CTE referenced multiple times in same outer query (Self-Join on CTE)
WITH regional_totals AS (
    SELECT region, SUM(deal_amount) AS total_rev
    FROM sales_pipeline
    GROUP BY region
)
SELECT r1.region AS region1, r1.total_rev AS rev1, 
       r2.region AS region2, r2.total_rev AS rev2
FROM regional_totals r1
JOIN regional_totals r2 ON r1.region != r2.region
LIMIT 5;

-- Example 5: Basic Recursive CTE generating a series of numbers (1 to 5)
WITH RECURSIVE number_series AS (
    SELECT 1 AS num
    UNION ALL
    SELECT num + 1 FROM number_series WHERE num < 5
)
SELECT num FROM number_series;

-- Example 6: Recursive CTE traversing organizational hierarchy tree (Level 1 to N)
WITH RECURSIVE emp_tree AS (
    SELECT emp_id, emp_name, job_title, manager_id, 1 AS depth
    FROM org_hierarchy
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT e.emp_id, e.emp_name, e.job_title, e.manager_id, t.depth + 1
    FROM org_hierarchy e
    JOIN emp_tree t ON e.manager_id = t.emp_id
)
SELECT depth, emp_name, job_title FROM emp_tree ORDER BY depth ASC;

-- Example 7: Recursive CTE formatting organizational visual tree path
WITH RECURSIVE path_tree AS (
    SELECT emp_id, emp_name, emp_name AS org_path
    FROM org_hierarchy
    WHERE manager_id IS NULL
    
    UNION ALL
    
    SELECT e.emp_id, e.emp_name, (p.org_path || ' -> ' || e.emp_name)
    FROM org_hierarchy e
    JOIN path_tree p ON e.manager_id = p.emp_id
)
SELECT emp_id, org_path FROM path_tree;

-- Example 8: Calculating total department management headcount recursively
WITH RECURSIVE sub_tree AS (
    SELECT emp_id, emp_name, manager_id
    FROM org_hierarchy
    WHERE emp_name = 'VP Mark'
    
    UNION ALL
    
    SELECT e.emp_id, e.emp_name, e.manager_id
    FROM org_hierarchy e
    JOIN sub_tree s ON e.manager_id = s.emp_id
)
SELECT COUNT(*) AS total_reporting_under_mark FROM sub_tree;

-- Example 9: CTE evaluating ratio relative to overall total
WITH total_rev AS (
    SELECT SUM(deal_amount) AS grand_total FROM sales_pipeline WHERE stage = 'Closed Won'
),
rep_rev AS (
    SELECT sales_rep, SUM(deal_amount) AS rep_total FROM sales_pipeline WHERE stage = 'Closed Won' GROUP BY sales_rep
)
SELECT r.sales_rep, r.rep_total, (r.rep_total / t.grand_total * 100.0) AS pct_contribution
FROM rep_rev r
CROSS JOIN total_rev t;

-- Example 10: Using CTE with DML INSERT ... SELECT
CREATE TEMP TABLE top_sales_reps (rep_name VARCHAR(50), total_val DECIMAL(10,2));

WITH top_performers AS (
    SELECT sales_rep, SUM(deal_amount) AS tot 
    FROM sales_pipeline 
    GROUP BY sales_rep 
    HAVING SUM(deal_amount) > 50000
)
INSERT INTO top_sales_reps (rep_name, total_val)
SELECT sales_rep, tot FROM top_performers;

SELECT * FROM top_sales_reps;

-- Example 11: CTE with UPDATE statement
WITH low_salary_devs AS (
    SELECT emp_id FROM org_hierarchy WHERE job_title LIKE '%Developer%' AND salary < 80000
)
UPDATE org_hierarchy
SET salary = salary + 5000
WHERE emp_id IN (SELECT emp_id FROM low_salary_devs);

-- Example 12: CTE with DELETE statement
WITH lost_prospects AS (
    SELECT deal_id FROM sales_pipeline WHERE stage = 'Prospecting' AND deal_amount < 15000
)
DELETE FROM sales_pipeline
WHERE deal_id IN (SELECT deal_id FROM lost_prospects);

-- Example 13: Generating dynamic date sequences with Recursive CTE
WITH RECURSIVE date_range AS (
    SELECT DATE('2026-07-01') AS cal_date
    UNION ALL
    SELECT DATE(cal_date, '+1 day')
    FROM date_range
    WHERE cal_date < '2026-07-05'
)
SELECT cal_date FROM date_range;

-- Example 14: Combining CTE with window aggregate functions
WITH ranked_deals AS (
    SELECT sales_rep, deal_amount, stage,
           ROW_NUMBER() OVER (PARTITION BY sales_rep ORDER BY deal_amount DESC) AS deal_rank
    FROM sales_pipeline
)
SELECT sales_rep, deal_amount FROM ranked_deals WHERE deal_rank = 1;

-- Example 15: Calculating cumulative running total inside CTE
WITH daily_deals AS (
    SELECT close_date, SUM(deal_amount) AS day_total
    FROM sales_pipeline
    WHERE close_date IS NOT NULL
    GROUP BY close_date
)
SELECT close_date, day_total,
       SUM(day_total) OVER (ORDER BY close_date ASC) AS running_total
FROM daily_deals;

-- Example 16: Recursive CTE for exponential growth modeling (Compound interest)
WITH RECURSIVE compound_interest AS (
    SELECT 1 AS year, 10000.00 AS principal
    UNION ALL
    SELECT year + 1, principal * 1.07
    FROM compound_interest
    WHERE year < 5
)
SELECT year, ROUND(principal, 2) AS investment_value FROM compound_interest;

-- Example 17: CTE filtering duplicate rows
WITH sales_dedup AS (
    SELECT DISTINCT sales_rep, region FROM sales_pipeline
)
SELECT COUNT(*) AS unique_rep_region_pairs FROM sales_dedup;

-- Example 18: CTE for conditional data categorization
WITH deal_buckets AS (
    SELECT deal_id, deal_amount,
           CASE WHEN deal_amount >= 100000 THEN 'Enterprise'
                WHEN deal_amount >= 50000 THEN 'Mid-Market'
                ELSE 'SMB'
           END AS segment
    FROM sales_pipeline
)
SELECT segment, COUNT(*) AS deal_count FROM deal_buckets GROUP BY segment;

-- Example 19: Comparing managerial vs developer total payroll using CTE
WITH payroll_by_role AS (
    SELECT CASE WHEN job_title LIKE '%VP%' OR job_title LIKE '%CEO%' OR job_title LIKE '%Director%' THEN 'Management'
                ELSE 'Staff'
           END AS role_type,
           SUM(salary) AS total_payroll
    FROM org_hierarchy
    GROUP BY CASE WHEN job_title LIKE '%VP%' OR job_title LIKE '%CEO%' OR job_title LIKE '%Director%' THEN 'Management'
                  ELSE 'Staff'
             END
)
SELECT role_type, total_payroll FROM payroll_by_role;

-- Example 20: Clean up temporary artifact tables created during CTE module
DROP TABLE IF EXISTS top_sales_reps;
