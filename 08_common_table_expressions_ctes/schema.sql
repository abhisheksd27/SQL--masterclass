-- Module 08: Common Table Expressions (CTEs) - Schema & Seed Data

DROP TABLE IF EXISTS sales_pipeline;
DROP TABLE IF EXISTS org_hierarchy;

CREATE TABLE org_hierarchy (
    emp_id INTEGER PRIMARY KEY AUTOINCREMENT,
    emp_name VARCHAR(50) NOT NULL,
    job_title VARCHAR(50) NOT NULL,
    manager_id INTEGER,
    salary DECIMAL(10,2),
    FOREIGN KEY (manager_id) REFERENCES org_hierarchy(emp_id)
);

CREATE TABLE sales_pipeline (
    deal_id INTEGER PRIMARY KEY AUTOINCREMENT,
    sales_rep VARCHAR(50) NOT NULL,
    region VARCHAR(30) NOT NULL,
    deal_amount DECIMAL(10,2) NOT NULL,
    stage VARCHAR(30) NOT NULL,
    close_date DATE
);

INSERT INTO org_hierarchy (emp_id, emp_name, job_title, manager_id, salary) VALUES
(1, 'CEO Elizabeth', 'Chief Executive Officer', NULL, 250000.00),
(2, 'VP Mark', 'VP of Engineering', 1, 180000.00),
(3, 'VP Sarah', 'VP of Sales', 1, 175000.00),
(4, 'Director Tim', 'Engineering Director', 2, 135000.00),
(5, 'Lead Alice', 'Tech Lead', 4, 110000.00),
(6, 'Dev Bob', 'Senior Developer', 5, 95000.00),
(7, 'Dev Charlie', 'Junior Developer', 5, 70000.00),
(8, 'Manager Diana', 'Sales Manager', 3, 120000.00),
(9, 'Rep Evan', 'Account Executive', 8, 85000.00);

INSERT INTO sales_pipeline (sales_rep, region, deal_amount, stage, close_date) VALUES
('Rep Evan', 'North', 45000.00, 'Closed Won', '2026-07-10'),
('Rep Evan', 'North', 12000.00, 'Prospecting', '2026-08-15'),
('Manager Diana', 'South', 85000.00, 'Closed Won', '2026-07-22'),
('Rep Evan', 'North', 65000.00, 'Closed Won', '2026-07-28'),
('VP Sarah', 'East', 150000.00, 'Closed Won', '2026-07-05'),
('VP Sarah', 'West', 30000.00, 'Negotiation', '2026-08-30');
