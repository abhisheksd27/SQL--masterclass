-- Module 02: DDL & Constraints - Schema & Seed Data

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(100) NOT NULL,
    sku VARCHAR(30) UNIQUE NOT NULL,
    price DECIMAL(10, 2) NOT NULL CHECK(price > 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK(stock_quantity >= 0),
    category_id INTEGER,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    customer_name VARCHAR(100) NOT NULL,
    order_date DATE DEFAULT (DATE('now')),
    total_amount DECIMAL(10, 2) DEFAULT 0.00 CHECK(total_amount >= 0)
);

CREATE TABLE order_items (
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK(quantity > 0),
    unit_price DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (order_id, product_id),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

INSERT INTO categories (category_name) VALUES ('Electronics'), ('Books'), ('Clothing'), ('Home & Kitchen');

INSERT INTO products (product_name, sku, price, stock_quantity, category_id) VALUES
('Wireless Mouse', 'ELE-001', 29.99, 150, 1),
('Mechanical Keyboard', 'ELE-002', 89.50, 80, 1),
('SQL Mastery Handbook', 'BOK-001', 45.00, 200, 2),
('Cotton T-Shirt', 'CLO-001', 19.99, 300, 3),
('Coffee Maker', 'HOM-001', 59.99, 45, 4);

INSERT INTO orders (customer_name, order_date, total_amount) VALUES
('Alice Walker', '2026-08-01', 119.49),
('Bob Miller', '2026-08-02', 45.00),
('Charlie Davis', '2026-08-03', 109.48);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 29.99),
(1, 2, 1, 89.50),
(2, 3, 1, 45.00),
(3, 4, 1, 19.99),
(3, 5, 1, 89.49);
