-- Module 05: Aggregation & Grouping - Schema & Seed Data

DROP TABLE IF EXISTS store_sales;

CREATE TABLE store_sales (
    sale_id INTEGER PRIMARY KEY AUTOINCREMENT,
    region VARCHAR(30) NOT NULL,
    store_name VARCHAR(50) NOT NULL,
    sales_rep VARCHAR(50) NOT NULL,
    category VARCHAR(30) NOT NULL,
    sale_amount DECIMAL(10,2) NOT NULL,
    commission DECIMAL(8,2),
    sale_date DATE NOT NULL
);

INSERT INTO store_sales (region, store_name, sales_rep, category, sale_amount, commission, sale_date) VALUES
('North', 'Store Alpha', 'Alice', 'Electronics', 1200.00, 120.00, '2026-07-01'),
('North', 'Store Alpha', 'Alice', 'Furniture', 450.00, 45.00, '2026-07-02'),
('North', 'Store Alpha', 'Bob', 'Electronics', 850.00, 85.00, '2026-07-03'),
('North', 'Store Beta', 'Charlie', 'Electronics', 2300.00, 230.00, '2026-07-01'),
('North', 'Store Beta', 'Charlie', 'Apparel', 150.00, 15.00, '2026-07-04'),
('South', 'Store Gamma', 'Diana', 'Furniture', 3100.00, 310.00, '2026-07-02'),
('South', 'Store Gamma', 'Diana', 'Electronics', 950.00, 95.00, '2026-07-05'),
('South', 'Store Delta', 'Evan', 'Apparel', 620.00, NULL, '2026-07-03'),
('South', 'Store Delta', 'Evan', 'Furniture', 1100.00, 110.00, '2026-07-06'),
('West', 'Store Epsilon', 'Fiona', 'Electronics', 1750.00, 175.00, '2026-07-04');
