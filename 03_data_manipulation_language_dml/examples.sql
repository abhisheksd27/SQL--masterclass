-- Module 03: DML & Row Mutations - 20 Executable Example Scripts

-- Example 1: Basic single-row INSERT specifying column names
INSERT INTO customers (first_name, last_name, email, status, credit_limit)
VALUES ('Eleanor', 'Roosevelt', 'eleanor.r@example.com', 'ACTIVE', 3000.00);

-- Example 2: INSERT relying on DEFAULT column constraints
INSERT INTO customers (first_name, last_name, email)
VALUES ('George', 'Washington', 'george.w@example.com');

-- Example 3: Multi-row batch INSERT statement
INSERT INTO accounts (customer_id, account_type, balance) VALUES
(4, 'CHECKING', 850.00),
(5, 'SAVINGS', 12000.00),
(5, 'INVESTMENT', 45000.00);

-- Example 4: Simple UPDATE matching primary key
UPDATE customers
SET credit_limit = 6000.00
WHERE customer_id = 1;

-- Example 5: UPDATE multiple columns simultaneously
UPDATE customers
SET status = 'INACTIVE', credit_limit = 0.00
WHERE customer_id = 3;

-- Example 6: Incremental UPDATE based on existing column values
UPDATE accounts
SET balance = balance + 100.00
WHERE account_type = 'CHECKING';

-- Example 7: UPDATE with conditional CASE WHEN expression
UPDATE customers
SET credit_limit = CASE
    WHEN credit_limit >= 5000.00 THEN credit_limit * 1.15
    ELSE credit_limit * 1.05
END;

-- Example 8: Basic DELETE statement matching specific predicate
DELETE FROM accounts
WHERE account_id = 4;

-- Example 9: Subquery-driven INSERT INTO ... SELECT
INSERT INTO customer_rewards (customer_id, points_balance, tier_level)
SELECT customer_id, 100, 'SILVER'
FROM customers
WHERE credit_limit > 3000.00;

-- Example 10: UPSERT (ON CONFLICT DO UPDATE) inserting new key
INSERT INTO customer_rewards (customer_id, points_balance, tier_level)
VALUES (3, 50, 'BRONZE')
ON CONFLICT(customer_id) 
DO UPDATE SET points_balance = customer_rewards.points_balance + EXCLUDED.points_balance;

-- Example 11: UPSERT catching existing conflict and updating points
INSERT INTO customer_rewards (customer_id, points_balance, tier_level)
VALUES (1, 250, 'GOLD')
ON CONFLICT(customer_id) 
DO UPDATE SET points_balance = customer_rewards.points_balance + EXCLUDED.points_balance,
              tier_level = EXCLUDED.tier_level;

-- Example 12: Inspect rewards table state after UPSERTs
SELECT * FROM customer_rewards;

-- Example 13: DELETE rows based on subquery condition
DELETE FROM accounts
WHERE customer_id IN (SELECT customer_id FROM customers WHERE status = 'INACTIVE');

-- Example 14: Inspect accounts state after subquery deletion
SELECT * FROM accounts;

-- Example 15: Bulk copy active customers into temporary target table
CREATE TEMP TABLE active_customer_backup AS
SELECT * FROM customers WHERE status = 'ACTIVE';

-- Example 16: Verify contents of backup table
SELECT count(*) AS total_backed_up FROM active_customer_backup;

-- Example 17: Multi-row UPDATE using IN list predicate
UPDATE customers
SET status = 'VIP'
WHERE customer_id IN (1, 2);

-- Example 18: Resetting credit limits for non-VIP customers
UPDATE customers
SET credit_limit = 1500.00
WHERE status != 'VIP';

-- Example 19: Inspect final state of customers table
SELECT customer_id, first_name, status, credit_limit FROM customers;

-- Example 20: Clean up temporary DML artifact tables
DROP TABLE IF EXISTS active_customer_backup;
