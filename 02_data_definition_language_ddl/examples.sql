-- Module 02: DDL & Constraints - 20 Executable Example Scripts

-- Example 1: Basic CREATE TABLE with Primary Key and Data Types
CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    company_name VARCHAR(100) NOT NULL,
    contact_email VARCHAR(100)
);

-- Example 2: Adding UNIQUE constraint to existing table schema
CREATE TABLE gift_cards (
    card_id INTEGER PRIMARY KEY AUTOINCREMENT,
    card_code VARCHAR(20) UNIQUE NOT NULL,
    balance DECIMAL(10,2) CHECK(balance >= 0)
);

-- Example 3: Adding DEFAULT values for timestamps and status flags
CREATE TABLE user_accounts (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'PENDING',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Example 4: Enforcing multi-column CHECK constraint
CREATE TABLE promotional_discounts (
    discount_id INTEGER PRIMARY KEY AUTOINCREMENT,
    min_spend DECIMAL(10,2),
    discount_amount DECIMAL(10,2),
    CHECK(discount_amount < min_spend)
);

-- Example 5: Defining Foreign Key with ON DELETE CASCADE
CREATE TABLE customer_addresses (
    address_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    street VARCHAR(150) NOT NULL,
    city VARCHAR(50) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE
);

-- Example 6: Defining Foreign Key with ON DELETE SET NULL
CREATE TABLE product_reviews (
    review_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER,
    rating INTEGER CHECK(rating BETWEEN 1 AND 5),
    review_text TEXT,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE SET NULL
);

-- Example 7: Creating Composite Primary Key for Many-to-Many table
CREATE TABLE product_suppliers (
    product_id INTEGER NOT NULL,
    supplier_id INTEGER NOT NULL,
    supply_price DECIMAL(10,2),
    PRIMARY KEY (product_id, supplier_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id)
);

-- Example 8: ALTER TABLE ADD COLUMN
ALTER TABLE suppliers ADD COLUMN country VARCHAR(50) DEFAULT 'USA';

-- Example 9: ALTER TABLE RENAME COLUMN
ALTER TABLE suppliers RENAME COLUMN contact_email TO email_address;

-- Example 10: ALTER TABLE RENAME TO (rename table)
ALTER TABLE user_accounts RENAME TO app_users;

-- Example 11: ALTER TABLE DROP COLUMN
ALTER TABLE suppliers DROP COLUMN country;

-- Example 12: Creating table with conditional IF NOT EXISTS check
CREATE TABLE IF NOT EXISTS system_logs (
    log_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_type VARCHAR(50),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Example 13: Creating a temporary table (session-scoped)
CREATE TEMP TABLE temp_inventory_audit (
    product_id INT,
    expected_count INT,
    actual_count INT
);

-- Example 14: Creating table directly from SELECT statement (CTAS pattern)
CREATE TABLE premium_products AS
SELECT product_id, product_name, price 
FROM products 
WHERE price > 50.00;

-- Example 15: Viewing schema structure of CTAS table
SELECT product_id, product_name, price FROM premium_products;

-- Example 16: Dropping a table conditionally with IF EXISTS
DROP TABLE IF EXISTS temp_inventory_audit;

-- Example 17: Querying SQLite sqlite_master table to inspect database DDL
SELECT type, name, sql FROM sqlite_master WHERE type='table';

-- Example 18: Adding data to newly altered DDL table structure
INSERT INTO app_users (username) VALUES ('johndoe_99');
SELECT * FROM app_users;

-- Example 19: Testing CHECK constraint enforcement
-- Expect failure if price <= 0 (Demonstrated via valid insert first)
INSERT INTO gift_cards (card_code, balance) VALUES ('GC-2026-X1', 50.00);
SELECT * FROM gift_cards;

-- Example 20: Clean up experiment tables created during DDL module
DROP TABLE IF EXISTS gift_cards;
DROP TABLE IF EXISTS promotional_discounts;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS product_suppliers;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS premium_products;
