-- Module 04: DQL Advanced Filtering & Sorting - Schema & Seed Data

DROP TABLE IF EXISTS product_catalog;

CREATE TABLE product_catalog (
    product_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    brand VARCHAR(50),
    price DECIMAL(10,2),
    rating DECIMAL(3,2),
    stock_count INTEGER,
    discount_pct INTEGER DEFAULT 0,
    tags TEXT
);

INSERT INTO product_catalog (product_name, category, brand, price, rating, stock_count, discount_pct, tags) VALUES
('Ultra HD Smart TV 55', 'Electronics', 'TechCorp', 499.99, 4.7, 45, 10, 'smart,4k,tv,electronics'),
('Wireless Noise Canceling Headphones', 'Electronics', 'AudioPhonic', 199.50, 4.8, 120, 15, 'wireless,audio,bluetooth'),
('Gaming Laptop 16GB RAM', 'Computers', 'TechCorp', 1299.00, 4.5, 15, 5, 'gaming,laptop,high-performance'),
('Ergonomic Office Chair', 'Furniture', 'ComfortLine', 249.00, 4.2, 0, 0, 'office,chair,ergonomic'),
('Stainless Steel Water Bottle', 'Outdoors', 'HydroGear', 25.00, 4.9, 300, 20, 'water,bottle,stainless'),
('Mechanical Gaming Keyboard', 'Computers', 'KeyMaster', 89.99, 4.6, 85, 0, 'keyboard,gaming,rgb'),
('4K Webcam with Microphone', 'Electronics', 'TechCorp', 79.99, 4.1, 60, 5, 'webcam,video,streaming'),
('Standing Desk Dual Motor', 'Furniture', 'ComfortLine', 450.00, 4.4, 12, 10, 'office,desk,standing'),
('Bluetooth Portable Speaker', 'Electronics', 'AudioPhonic', 49.99, 3.9, 210, 0, 'audio,speaker,portable'),
('Pro Running Shoes', 'Apparel', 'SportFit', NULL, 4.3, 50, 0, 'running,shoes,sports');
