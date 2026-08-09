# Module 09: Advanced Window Functions - Practice Questions & Solutions

This document contains **16 practice questions** covering window function partitioning, ranking (`ROW_NUMBER`, `RANK`, `DENSE_RANK`), navigation (`LAG`, `LEAD`), and sliding window frames (`ROWS BETWEEN`).

---

## 🟢 Basic Level Questions

### Q1: Ranking Rows with ROW_NUMBER()
**Question**: Write a query to assign a sequential row number to every employee in `employee_payroll` ordered by `salary` descending.

**Solution**:
```sql
SELECT emp_name, salary, 
       ROW_NUMBER() OVER (ORDER BY salary DESC) AS rank_num 
FROM employee_payroll;
```
**Explanation**:
- `ROW_NUMBER() OVER (ORDER BY salary DESC)` numbers employees sequentially from highest salary to lowest.

---

### Q2: Partitioned Ranking per Department
**Question**: Assign sequential row numbers to employees within each department independently, ordered by `hire_date` ascending.

**Solution**:
```sql
SELECT emp_name, department, hire_date, 
       ROW_NUMBER() OVER (PARTITION BY department ORDER BY hire_date ASC) AS dept_hire_seq 
FROM employee_payroll;
```
**Explanation**:
- `PARTITION BY department` resets the counter sequence to 1 at the start of each department partition.

---

### Q3: Calculating Department Aggregate Running Sum
**Question**: Calculate a running total of employee salaries across the entire company ordered by `hire_date`.

**Solution**:
```sql
SELECT emp_name, hire_date, salary, 
       SUM(salary) OVER (ORDER BY hire_date ASC) AS cumulative_payroll 
FROM employee_payroll;
```
**Explanation**:
- Standard `SUM(salary) OVER (ORDER BY hire_date)` defaults to `ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`, accumulating running totals.

---

### Q4: Accessing Previous Row Values (`LAG`)
**Question**: For each stock trade in `daily_stock_prices`, retrieve the `closing_price` of the previous trading day for ticker `AAPL`.

**Solution**:
```sql
SELECT trade_date, closing_price, 
       LAG(closing_price, 1) OVER (ORDER BY trade_date ASC) AS prev_day_close 
FROM daily_stock_prices 
WHERE ticker = 'AAPL';
```
**Explanation**:
- `LAG(closing_price, 1)` inspects the prior row's value within the ordered partition.

---

### Q5: Partitioned Salary Quartiles (`NTILE`)
**Question**: Divide all employees into 4 salary quartiles (1 = highest paid, 4 = lowest paid).

**Solution**:
```sql
SELECT emp_name, salary, 
       NTILE(4) OVER (ORDER BY salary DESC) AS quartile 
FROM employee_payroll;
```
**Explanation**:
- `NTILE(4)` splits rows into 4 balanced numerical bucket groups.

---

## 🟡 Intermediate Level Questions

### Q6: Top-1 Earner per Department Pattern
**Question**: Write a query to select the highest earner in each department using `DENSE_RANK()`.

**Solution**:
```sql
WITH ranked_emp AS (
    SELECT emp_name, department, salary, 
           DENSE_RANK() OVER (PARTITION BY department ORDER BY salary DESC) AS rnk 
    FROM employee_payroll
)
SELECT emp_name, department, salary 
FROM ranked_emp 
WHERE rnk = 1;
```
**Explanation**:
- Encloses window ranking inside a CTE, filtering for `rnk = 1` in the outer query.

---

### Q7: Day-over-Day Percentage Change Calculation
**Question**: Calculate the day-over-day percentage return for `MSFT` stock prices: `(current - prev) / prev * 100.0`.

**Solution**:
```sql
WITH price_lag AS (
    SELECT trade_date, closing_price, 
           LAG(closing_price, 1) OVER (ORDER BY trade_date ASC) AS prev_price 
    FROM daily_stock_prices 
    WHERE ticker = 'MSFT'
)
SELECT trade_date, closing_price, prev_price, 
       ROUND((closing_price - prev_price) / prev_price * 100.0, 2) AS daily_return_pct 
FROM price_lag 
WHERE prev_price IS NOT NULL;
```
**Explanation**:
- CTE retrieves previous closing price; outer query performs percentage math.

---

### Q8: 3-Day Moving Average Frame
**Question**: Calculate a 3-day moving average of stock closing prices for `AAPL` using `ROWS BETWEEN 2 PRECEDING AND CURRENT ROW`.

**Solution**:
```sql
SELECT trade_date, closing_price, 
       AVG(closing_price) OVER (
           ORDER BY trade_date ASC 
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ) AS moving_avg_3d 
FROM daily_stock_prices 
WHERE ticker = 'AAPL';
```
**Explanation**:
- Sliding window frame includes current row plus 2 preceding rows (total 3-row moving window).

---

### Q9: Individual Value vs Department Mean Difference
**Question**: Display each employee's name, salary, department average salary, and the dollar difference between their salary and the department average.

**Solution**:
```sql
SELECT emp_name, department, salary, 
       AVG(salary) OVER (PARTITION BY department) AS dept_avg, 
       (salary - AVG(salary) OVER (PARTITION BY department)) AS diff_from_avg 
FROM employee_payroll;
```
**Explanation**:
- Evaluates department average analytically per row without collapsing rows.

---

### Q10: Fetching Highest Earner Name per Row (`FIRST_VALUE`)
**Question**: Display each employee alongside the name of the highest earner in their department using `FIRST_VALUE()`.

**Solution**:
```sql
SELECT emp_name, department, salary, 
       FIRST_VALUE(emp_name) OVER (
           PARTITION BY department 
           ORDER BY salary DESC
       ) AS highest_paid_in_dept 
FROM employee_payroll;
```
**Explanation**:
- `FIRST_VALUE(emp_name)` returns the top candidate string within each ordered department window.

---

## 🔴 Advanced Level Questions

### Q11: Explain Differences: `ROW_NUMBER()` vs `RANK()` vs `DENSE_RANK()`
**Question**: Given salaries `[100k, 90k, 90k, 80k]`, state the exact rank numbers produced by `ROW_NUMBER()`, `RANK()`, and `DENSE_RANK()`.

**Solution**:
- `ROW_NUMBER()`: **1, 2, 3, 4** (Strict sequence, no ties).
- `RANK()`: **1, 2, 2, 4** (Ties share rank 2; rank 3 skipped).
- `DENSE_RANK()`: **1, 2, 2, 3** (Ties share rank 2; no ranks skipped).

---

### Q12: Finding Gaps/Streaks (Gaps and Islands Problem)
**Question**: Given daily stock prices, write a query using `LAG()` to identify dates where stock prices dropped for 2 consecutive trading days.

**Solution**:
```sql
WITH price_trends AS (
    SELECT ticker, trade_date, closing_price, 
           LAG(closing_price, 1) OVER (PARTITION BY ticker ORDER BY trade_date) AS p1,
           LAG(closing_price, 2) OVER (PARTITION BY ticker ORDER BY trade_date) AS p2 
    FROM daily_stock_prices
)
SELECT ticker, trade_date, closing_price 
FROM price_trends 
WHERE closing_price < p1 AND p1 < p2;
```
**Explanation**:
- `LAG(col, 1)` and `LAG(col, 2)` inspect two preceding days to detect multi-day consecutive price drops.

---

### Q13: Default Frame Trap with `LAST_VALUE()`
**Question**: Why does `LAST_VALUE(salary) OVER (PARTITION BY dept ORDER BY salary DESC)` return the current row's salary instead of the lowest salary in the department? How do you fix it?

**Solution**:
- The default frame when `ORDER BY` is present is `RANGE BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW`. Therefore, `LAST_VALUE()` evaluates up to the **current row**, returning the current row's value!
- **Fix**: Explicitly define the frame: `ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING`.

---

### Q14: Calculating Percentage Share of Total Window
**Question**: Write a query to compute the percentage contribution of each employee's salary toward their department's total payroll.

**Solution**:
```sql
SELECT emp_name, department, salary, 
       (salary / SUM(salary) OVER (PARTITION BY department) * 100.0) AS pct_dept_share 
FROM employee_payroll;
```
**Explanation**:
- Divides scalar salary by window sum aggregate for the corresponding department partition.

---

### Q15: Finding Year-over-Year Salary Growth by Employee
**Question**: If employees receive annual raises, write a query using `LAG()` to find employees whose latest raise was greater than $5,000.00 compared to their prior salary record.

**Solution**:
```sql
WITH salary_history AS (
    SELECT emp_name, salary, hire_date, 
           LAG(salary, 1) OVER (PARTITION BY emp_name ORDER BY hire_date ASC) AS prev_sal 
    FROM employee_payroll
)
SELECT emp_name, salary, prev_sal, (salary - prev_sal) AS raise_amount 
FROM salary_history 
WHERE (salary - prev_sal) > 5000.00;
```
**Explanation**:
- Computes difference between current salary and previous salary row per employee partition.

---

### Q16: Filter Window Functions via QUALIFY Clause (Snowflake / Databricks / BigQuery)
**Question**: Explain how the ANSI standard `QUALIFY` clause simplifies queries containing window functions compared to standard SQL.

**Solution**:
- Standard SQL requires wrapping window functions in a subquery or CTE to filter results (`WHERE rnk = 1`).
- Engines supporting `QUALIFY` allow filtering window functions directly in the main query:
  `SELECT ... FROM table QUALIFY ROW_NUMBER() OVER (PARTITION BY dept ORDER BY salary DESC) = 1;`
