-- Module 06: Joins & Set Operations - Schema & Seed Data

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS marketing_leads;
DROP TABLE IF EXISTS users;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY AUTOINCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    parent_category_id INTEGER,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE SET NULL
);

CREATE TABLE suppliers (
    supplier_id INTEGER PRIMARY KEY AUTOINCREMENT,
    supplier_name VARCHAR(100) NOT NULL,
    country VARCHAR(50) NOT NULL DEFAULT 'USA',
    rating DECIMAL(3,2)
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category_id INTEGER,
    supplier_id INTEGER,
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE SET NULL,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE SET NULL
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    membership_tier VARCHAR(20) DEFAULT 'Bronze',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER,
    order_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Pending',
    total_amount DECIMAL(10,2) NOT NULL CHECK (total_amount >= 0),
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE SET NULL
);

CREATE TABLE order_items (
    item_id INTEGER PRIMARY KEY AUTOINCREMENT,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price DECIMAL(10,2) NOT NULL CHECK (unit_price >= 0),
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT
);

CREATE TABLE marketing_leads (
    lead_id INTEGER PRIMARY KEY AUTOINCREMENT,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    source VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (category_name, parent_category_id) VALUES
('Electronics', NULL),
('Computers', 1),
('Audio', 1),
('Accessories', 1),
('Apparel', NULL),
('Mens Clothing', 5),
('Womens Clothing', 5),
('Home Office', NULL),
('Furniture', 8);

INSERT INTO suppliers (supplier_name, country, rating) VALUES
('TechCorp USA', 'USA', 4.8),
('AudioMax Japan', 'Japan', 4.5),
('Global Goods UK', 'UK', 4.2),
('Nordic Design Sweden', 'Sweden', 4.9),
('Apex Logistics USA', 'USA', 3.9),
('Orient Traders China', 'China', 4.1),
('EuroSupply Germany', 'Germany', 4.7),
('Unrated Startups Ltd', 'Canada', 3.5);

INSERT INTO products (product_name, category_id, supplier_id, unit_price, stock_quantity) VALUES
('Pro Laptop 15', 2, 1, 1299.99, 45),
('Wireless Headphones', 3, 2, 199.99, 120),
('Ergonomic Desk Chair', 9, 4, 349.50, 30),
('Mechanical Keyboard', 4, 1, 129.00, 85),
('USB-C Fast Charger', 4, 6, 25.00, 300),
('Smart Noise-Canceling Earbuds', 3, 2, 249.99, 60),
('Cotton Crewneck T-Shirt', 6, 3, 29.99, 200),
('Leather Biker Jacket', 6, 3, 299.00, 15),
('Standing Desk Converter', 9, 4, 219.00, 25),
('Unassigned Prototype Gadget', NULL, NULL, 499.99, 5);

INSERT INTO users (full_name, email, membership_tier) VALUES
('Alice Smith', 'alice@example.com', 'Gold'),
('Bob Jones', 'bob@example.com', 'Silver'),
('Charlie Brown', 'charlie@example.com', 'Bronze'),
('Diana Prince', 'diana@example.com', 'Platinum'),
('Evan Wright', 'evan@example.com', 'Gold'),
('Fiona Gallagher', 'fiona@example.com', 'Bronze'),
('George Clark', 'george@example.com', 'Silver'),
('Hannah Abbott', 'hannah@example.com', 'Bronze'),
('Ian Malcolm', 'ian@example.com', 'Gold'),
('Julia Roberts', 'julia@example.com', 'Silver');

INSERT INTO orders (user_id, order_date, status, total_amount) VALUES
(1, '2024-01-10', 'Completed', 1499.98),
(1, '2024-02-14', 'Completed', 199.99),
(2, '2024-02-20', 'Completed', 349.50),
(3, '2024-03-01', 'Shipped', 129.00),
(4, '2024-03-15', 'Completed', 1848.98),
(4, '2024-04-02', 'Pending', 249.99),
(5, '2024-04-10', 'Cancelled', 59.98),
(6, '2024-05-01', 'Completed', 299.00),
(7, '2024-05-18', 'Shipped', 219.00),
(NULL, '2024-06-01', 'Pending', 499.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price) VALUES
(1, 1, 1, 1299.99),
(1, 2, 1, 199.99),
(2, 2, 1, 199.99),
(3, 3, 1, 349.50),
(4, 4, 1, 129.00),
(5, 1, 1, 1299.99),
(5, 6, 1, 249.99),
(5, 8, 1, 299.00),
(6, 6, 1, 249.99),
(7, 5, 2, 25.00),
(8, 8, 1, 299.00),
(9, 9, 1, 219.00),
(10, 10, 1, 499.99);

INSERT INTO marketing_leads (full_name, email, source) VALUES
('Alice Smith', 'alice@example.com', 'Webinar'),
('Bob Jones', 'bob@example.com', 'Google Ads'),
('Hannah Abbott', 'hannah@example.com', 'Referral'),
('Karen Page', 'karen@example.com', 'LinkedIn'),
('Liam Neeson', 'liam@example.com', 'Trade Show');
