-- Module 10: Built-in Functions - Schema & Seed Data

DROP TABLE IF EXISTS customer_contacts;
DROP TABLE IF EXISTS billing_invoices;

CREATE TABLE customer_contacts (
    contact_id INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    raw_phone VARCHAR(30),
    email_address VARCHAR(100),
    registration_date DATE,
    account_balance DECIMAL(10,2)
);

CREATE TABLE billing_invoices (
    invoice_id INTEGER PRIMARY KEY AUTOINCREMENT,
    contact_id INTEGER,
    invoice_date TIMESTAMP NOT NULL,
    due_date DATE NOT NULL,
    amount_due DECIMAL(10,2) NOT NULL,
    paid_date TIMESTAMP,
    FOREIGN KEY (contact_id) REFERENCES customer_contacts(contact_id)
);

INSERT INTO customer_contacts (first_name, last_name, raw_phone, email_address, registration_date, account_balance) VALUES
('  John  ', 'DOE', '+1 (555) 123-4567', 'JOHN.DOE@EXAMPLE.COM', '2025-01-15', -45.50),
('Alice', 'smith', '555.987.6543', 'alice.smith@domain.org', '2024-11-20', 1250.75),
(' Robert ', ' Johnson ', '555-444-3333', 'robert.j@example.com', '2023-06-10', 0.00),
('EMMA', 'WATSON', NULL, 'emma.watson@movie.net', '2026-03-01', 899.99);

INSERT INTO billing_invoices (contact_id, invoice_date, due_date, amount_due, paid_date) VALUES
(1, '2026-06-01 09:15:00', '2026-06-15', 150.00, '2026-06-10 14:20:00'),
(2, '2026-06-05 10:30:00', '2026-06-19', 450.50, '2026-06-25 11:00:00'),
(3, '2026-06-10 16:45:00', '2026-06-24', 85.00, NULL),
(4, '2026-07-01 08:00:00', '2026-07-15', 1200.00, '2026-07-02 09:00:00');
