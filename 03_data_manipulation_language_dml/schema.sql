-- Module 03: DML & Row Mutations - Schema & Seed Data

DROP TABLE IF EXISTS customer_rewards;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers (
    customer_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(20) DEFAULT 'ACTIVE',
    credit_limit DECIMAL(10,2) DEFAULT 1000.00
);

CREATE TABLE accounts (
    account_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_id INTEGER NOT NULL,
    account_type VARCHAR(20) CHECK(account_type IN ('SAVINGS', 'CHECKING', 'INVESTMENT')),
    balance DECIMAL(12,2) DEFAULT 0.00 CHECK(balance >= 0),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE customer_rewards (
    customer_id INTEGER PRIMARY KEY,
    points_balance INTEGER DEFAULT 0,
    tier_level VARCHAR(20) DEFAULT 'BRONZE',
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

INSERT INTO customers (first_name, last_name, email, status, credit_limit) VALUES
('Alexander', 'Hamilton', 'alex.h@example.com', 'ACTIVE', 5000.00),
('Benjamin', 'Franklin', 'ben.f@example.com', 'ACTIVE', 7500.00),
('Clara', 'Barton', 'clara.b@example.com', 'SUSPENDED', 500.00),
('Daniel', 'Boone', 'daniel.b@example.com', 'ACTIVE', 2500.00);

INSERT INTO accounts (customer_id, account_type, balance) VALUES
(1, 'CHECKING', 1250.50),
(1, 'SAVINGS', 15000.00),
(2, 'SAVINGS', 34000.75),
(3, 'CHECKING', 120.00);
