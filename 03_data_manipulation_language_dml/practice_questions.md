# Module 03: DML & Row Mutations - Practice Questions & Solutions

This document contains **16 practice questions** covering DML row insertions, updates, deletes, bulk loading, and UPSERT semantics.

---

## 🟢 Basic Level Questions

### Q1: Inserting Records with Selected Attributes
**Question**: Insert a new customer `Grace Hopper` (`grace.h@example.com`) with a `credit_limit` of $4,500.00 into the `customers` table.

**Solution**:
```sql
INSERT INTO customers (first_name, last_name, email, credit_limit)
VALUES ('Grace', 'Hopper', 'grace.h@example.com', 4500.00);
```
**Explanation**:
- Explicitly supplying column targets populates non-specified columns (`status`) with their schema default value (`ACTIVE`).

---

### Q2: Updating Column Values
**Question**: Increase the credit limit of customer ID 2 by $1,000.00.

**Solution**:
```sql
UPDATE customers
SET credit_limit = credit_limit + 1000.00
WHERE customer_id = 2;
```
**Explanation**:
- Referencing `credit_limit` on the right-hand side of the assignment performs row-by-row relative math incrementation.

---

### Q3: Deleting Rows by ID
**Question**: Delete account ID 3 from the `accounts` table.

**Solution**:
```sql
DELETE FROM accounts
WHERE account_id = 3;
```
**Explanation**:
- Removes only the tuple row matching `account_id = 3`.

---

### Q4: Multi-Row Insertion Syntax
**Question**: Write a single SQL statement to insert two new accounts for customer ID 1: a `SAVINGS` account with balance $500.00 and a `CHECKING` account with balance $200.00.

**Solution**:
```sql
INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'SAVINGS', 500.00),
(1, 'CHECKING', 200.00);
```
**Explanation**:
- Comma-separated value tuples execute batch insertion in a single engine roundtrip.

---

### Q5: Mass Column Updates
**Question**: Set the status of all customers with a credit limit below $1,000.00 to `LOW_CREDIT`.

**Solution**:
```sql
UPDATE customers
SET status = 'LOW_CREDIT'
WHERE credit_limit < 1000.00;
```
**Explanation**:
- The `WHERE` clause filters rows meeting the predicate rule prior to modifying the `status` column.

---

## 🟡 Intermediate Level Questions

### Q6: Subquery Ingestion (`INSERT INTO ... SELECT`)
**Question**: Populate the `customer_rewards` table by giving 50 bonus points and `BRONZE` tier to all customers currently missing a rewards entry.

**Solution**:
```sql
INSERT INTO customer_rewards (customer_id, points_balance, tier_level)
SELECT customer_id, 50, 'BRONZE'
FROM customers
WHERE customer_id NOT IN (SELECT customer_id FROM customer_rewards);
```
**Explanation**:
- The inner query returns non-enrolled customer IDs; the outer `INSERT` ingests the query results dynamically.

---

### Q7: Conditional Salary/Credit Updates via CASE
**Question**: Update all customer credit limits based on status: `VIP` gets 20% increase, `ACTIVE` gets 10% increase, others remain unchanged.

**Solution**:
```sql
UPDATE customers
SET credit_limit = CASE
    WHEN status = 'VIP' THEN credit_limit * 1.20
    WHEN status = 'ACTIVE' THEN credit_limit * 1.10
    ELSE credit_limit
END;
```
**Explanation**:
- Evaluates `CASE` conditions sequentially per row to compute the new `credit_limit`.

---

### Q8: Subquery-Driven DELETE
**Question**: Delete all customer accounts belonging to customers whose status is set to `SUSPENDED`.

**Solution**:
```sql
DELETE FROM accounts
WHERE customer_id IN (
    SELECT customer_id 
    FROM customers 
    WHERE status = 'SUSPENDED'
);
```
**Explanation**:
- The subquery resolves the set of suspended customer IDs, passing them to `DELETE FROM accounts`.

---

### Q9: UPSERT Point Accumulation
**Question**: Write an UPSERT statement that inserts a reward record for `customer_id = 2` with 100 points. If the record already exists, add 100 points to the existing `points_balance`.

**Solution**:
```sql
INSERT INTO customer_rewards (customer_id, points_balance, tier_level)
VALUES (2, 100, 'BRONZE')
ON CONFLICT(customer_id) 
DO UPDATE SET points_balance = customer_rewards.points_balance + EXCLUDED.points_balance;
```
**Explanation**:
- `EXCLUDED.points_balance` references the proposed value (`100`), updating existing balance atomically.

---

### Q10: Restricting DELETE using WHERE EXISTS
**Question**: Delete customers who do NOT own any accounts in the `accounts` table.

**Solution**:
```sql
DELETE FROM customers
WHERE NOT EXISTS (
    SELECT 1 
    FROM accounts 
    WHERE accounts.customer_id = customers.customer_id
);
```
**Explanation**:
- Correlated subquery `NOT EXISTS` identifies parent customers without corresponding child account rows.

---

## 🔴 Advanced Level Questions

### Q11: Transactional DML Safety Patterns
**Question**: Explain how executing `UPDATE` or `DELETE` inside an explicit transaction block (`BEGIN TRANSACTION ... ROLLBACK`) protects against accidental data corruption.

**Solution**:
```sql
BEGIN TRANSACTION;

UPDATE accounts 
SET balance = balance - 500.00 
WHERE account_id = 1;

-- Audit check:
SELECT balance FROM accounts WHERE account_id = 1;

-- If satisfied:
COMMIT;
-- If error detected:
-- ROLLBACK;
```
**Explanation**:
- Transaction isolation prevents changes from becoming permanent until `COMMIT` is issued.

---

### Q12: Swapping Column Values in SQL
**Question**: Write a single SQL statement to swap the `first_name` and `last_name` columns for all rows in a table without using temporary variables.

**Solution**:
```sql
UPDATE customers
SET first_name = last_name,
    last_name = first_name;
```
**Explanation**:
- SQL evaluates right-hand side expressions based on row state **prior** to applying column modifications, making value swapping atomic.

---

### Q13: Cascading Updates vs Trigger Enforcement
**Question**: Does standard SQL ANSI foreign key syntax support `ON UPDATE CASCADE`? Explain its behavior when a parent Primary Key changes.

**Solution**:
- Yes. `FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON UPDATE CASCADE` automatically updates all child table foreign keys when a parent `customer_id` is updated.

---

### Q14: DML Execution Locks & Concurrency
**Question**: What happens when two concurrent database connections issue an `UPDATE` statement targeting the exact same row simultaneously?

**Solution**:
- The database engine acquires an exclusive row-level write lock (`X Lock`). The second transaction blocks/waits until the first transaction issues `COMMIT` or `ROLLBACK`.

---

### Q15: Restricting UPDATE via CTE / Join
**Question**: Update account balances by applying a $5.00 maintenance fee to all savings accounts owned by customers whose credit limit is under $2,000.00.

**Solution**:
```sql
UPDATE accounts
SET balance = balance - 5.00
WHERE account_type = 'SAVINGS'
  AND customer_id IN (
      SELECT customer_id 
      FROM customers 
      WHERE credit_limit < 2000.00
  );
```
**Explanation**:
- Filters target accounts using subquery evaluation on customer table attributes.

---

### Q16: Zero-Impact Data Cleaning Strategies
**Question**: Write a query to trim leading/trailing whitespace and convert all customer emails to lowercase across the entire `customers` table.

**Solution**:
```sql
UPDATE customers
SET email = LOWER(TRIM(email))
WHERE email != LOWER(TRIM(email));
```
**Explanation**:
- Adding `WHERE email != LOWER(TRIM(email))` ensures that only dirty/unformatted records are modified, saving write IO.
