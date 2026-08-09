-- Module 09: Window Functions - 20 Executable Example Scripts

-- Example 1: Basic ROW_NUMBER() overall query partitioning
SELECT emp_name, department, salary,
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS overall_rank
FROM employee_payroll;

-- Example 2: ROW_NUMBER() with PARTITION BY department
SELECT emp_name, department, salary,
       ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS dept_row_num
FROM employee_payroll;

-- Example 3: Comparing ROW_NUMBER(), RANK(), and DENSE_RANK() handling tied values
SELECT emp_name, department, salary,
       ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) AS row_num,
       RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk,
       DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS dense_rnk
FROM employee_payroll;

-- Example 4: Identifying Top-N salary earners per department using CTE + DENSE_RANK
WITH ranked_payroll AS (
    SELECT emp_name, department, salary,
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk
    FROM employee_payroll
)
SELECT emp_name, department, salary FROM ranked_payroll WHERE rnk = 1;

-- Example 5: Bucket division using NTILE(4) quartiles
SELECT emp_name, salary,
       NTILE(4) OVER (ORDER BY salary DESC) AS salary_quartile
FROM employee_payroll;

-- Example 6: Previous value retrieval using LAG() for stock price tracking
SELECT ticker, trade_date, closing_price,
       LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC) AS prev_close
FROM daily_stock_prices;

-- Example 7: Subsequent value retrieval using LEAD()
SELECT ticker, trade_date, closing_price,
       LEAD(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC) AS next_close
FROM daily_stock_prices;

-- Example 8: Calculating day-over-day price change using LAG()
SELECT ticker, trade_date, closing_price,
       (closing_price - LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC)) AS daily_change
FROM daily_stock_prices;

-- Example 9: Calculating day-over-day percentage return
SELECT ticker, trade_date, closing_price,
       ROUND((closing_price - LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC)) / 
             LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC) * 100.0, 2) AS pct_return
FROM daily_stock_prices;

-- Example 10: Running total cumulative calculation using SUM() OVER()
SELECT ticker, trade_date, closing_price, volume,
       SUM(volume) OVER (PARTITION BY ticker ORDER BY trade_date ASC 
                         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS cumulative_volume
FROM daily_stock_prices;

-- Example 11: Sliding 3-day moving average using ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
SELECT ticker, trade_date, closing_price,
       AVG(closing_price) OVER (PARTITION BY ticker ORDER BY trade_date ASC 
                                ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) AS moving_avg_3day
FROM daily_stock_prices;

-- Example 12: Comparing individual salary against department average
SELECT emp_name, department, salary,
       AVG(salary) OVER (PARTITION BY department) AS dept_avg_salary,
       (salary - AVG(salary) OVER (PARTITION BY department)) AS diff_from_dept_avg
FROM employee_payroll;

-- Example 13: FIRST_VALUE() window function retrieving department max salary earner name
SELECT emp_name, department, salary,
       FIRST_VALUE(emp_name) OVER (PARTITION BY department ORDER BY salary DESC) AS top_earner_in_dept
FROM employee_payroll;

-- Example 14: LAST_VALUE() window function with explicit UNBOUNDED FOLLOWING frame
SELECT emp_name, department, salary,
       LAST_VALUE(emp_name) OVER (PARTITION BY department ORDER BY salary DESC 
                                  ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING) AS lowest_earner_in_dept
FROM employee_payroll;

-- Example 15: Department total share percentage calculation
SELECT emp_name, department, salary,
       SUM(salary) OVER (PARTITION BY department) AS dept_total_payroll,
       (salary / SUM(salary) OVER (PARTITION BY department) * 100.0) AS pct_dept_payroll
FROM employee_payroll;

-- Example 16: Cumulative distribution calculation using CUME_DIST() emulation
SELECT emp_name, salary,
       ROUND((ROW_NUMBER() OVER (ORDER BY salary ASC) * 1.0 / (SELECT COUNT(*) FROM employee_payroll)), 2) AS salary_cume_dist
FROM employee_payroll;

-- Example 17: Identifying salary boundary gaps between adjacent employees
SELECT emp_name, salary,
       LAG(salary, 1) OVER (ORDER BY salary DESC) - salary AS salary_gap_from_next_highest
FROM employee_payroll;

-- Example 18: Multiple window functions sharing single WINDOW clause specification (ANSI standard style)
SELECT emp_name, department, salary,
       ROW_NUMBER() OVER w AS row_num,
       AVG(salary) OVER w AS running_dept_avg
FROM employee_payroll
WINDOW w AS (PARTITION BY department ORDER BY salary DESC);

-- Example 19: Finding stock price high-water mark up to current date
SELECT ticker, trade_date, closing_price,
       MAX(closing_price) OVER (PARTITION BY ticker ORDER BY trade_date ASC 
                                ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) AS high_water_mark
FROM daily_stock_prices;

-- Example 20: Comprehensive analytical report combining ranking, LAG, and window totals
SELECT ticker, trade_date, closing_price,
       ROW_NUMBER() OVER (PARTITION BY ticker ORDER BY trade_date ASC) AS day_num,
       LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date ASC) AS prev_close,
       AVG(closing_price) OVER (PARTITION BY ticker) AS avg_stock_price
FROM daily_stock_prices;
