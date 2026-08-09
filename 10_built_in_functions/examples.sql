-- Module 10: Built-in Functions - 20 Executable Example Scripts

-- Example 1: Trimming whitespace from strings using TRIM()
SELECT contact_id, TRIM(first_name) AS clean_first_name, TRIM(last_name) AS clean_last_name 
FROM customer_contacts;

-- Example 2: Case standardization using LOWER() and UPPER()
SELECT contact_id, LOWER(email_address) AS lower_email, UPPER(last_name) AS upper_last_name 
FROM customer_contacts;

-- Example 3: String length measurement using LENGTH()
SELECT first_name, LENGTH(TRIM(first_name)) AS char_count FROM customer_contacts;

-- Example 4: Substring extraction using SUBSTR()
SELECT email_address, SUBSTR(TRIM(email_address), 1, 4) AS email_prefix FROM customer_contacts;

-- Example 5: Finding character positions using INSTR()
SELECT email_address, INSTR(email_address, '@') AS at_sign_position FROM customer_contacts;

-- Example 6: Extracting domain names dynamically combining SUBSTR() and INSTR()
SELECT email_address, 
       SUBSTR(email_address, INSTR(email_address, '@') + 1) AS email_domain
FROM customer_contacts;

-- Example 7: Replacing characters using REPLACE()
SELECT raw_phone, REPLACE(REPLACE(REPLACE(REPLACE(raw_phone, ' ', ''), '(', ''), ')', ''), '-', '') AS digits_only
FROM customer_contacts
WHERE raw_phone IS NOT NULL;

-- Example 8: String padding emulation (formatting padded IDs)
SELECT contact_id, ('ID-' || SUBSTR('0000' || contact_id, -4)) AS formatted_id 
FROM customer_contacts;

-- Example 9: Rounding numbers using ROUND()
SELECT account_balance, ROUND(account_balance, 0) AS rounded_balance FROM customer_contacts;

-- Example 10: Ceiling and Floor math transformations using CEIL() and FLOOR()
SELECT account_balance, 
       CAST(account_balance + 0.99 AS INT) AS ceiling_approx,
       CAST(account_balance AS INT) AS floor_approx 
FROM customer_contacts;

-- Example 11: Absolute magnitude calculation using ABS()
SELECT account_balance, ABS(account_balance) AS balance_magnitude FROM customer_contacts;

-- Example 12: Modulo remainder calculations using % operator
SELECT contact_id, (contact_id % 2) AS is_even_id FROM customer_contacts;

-- Example 13: Extracting Year, Month, and Day components using STRFTIME()
SELECT registration_date,
       STRFTIME('%Y', registration_date) AS reg_year,
       STRFTIME('%m', registration_date) AS reg_month,
       STRFTIME('%d', registration_date) AS reg_day
FROM customer_contacts;

-- Example 14: Date arithmetic (Adding days using DATE())
SELECT due_date, DATE(due_date, '+30 days') AS extended_due_date FROM billing_invoices;

-- Example 15: Date arithmetic (Subtracting months)
SELECT registration_date, DATE(registration_date, '-6 months') AS six_months_prior FROM customer_contacts;

-- Example 16: Calculating age/days elapsed using JULIANDAY() difference
SELECT invoice_id, due_date, paid_date,
       ROUND(JULIANDAY(paid_date) - JULIANDAY(due_date), 1) AS days_paid_after_due
FROM billing_invoices
WHERE paid_date IS NOT NULL;

-- Example 17: Date truncation (Banning timestamp to first day of month)
SELECT invoice_date, DATE(invoice_date, 'start of month') AS invoice_month_start FROM billing_invoices;

-- Example 18: Explicit type conversion using CAST()
SELECT contact_id, CAST(account_balance AS VARCHAR) AS balance_str, CAST('2026' AS INTEGER) AS year_num 
FROM customer_contacts;

-- Example 19: Formatting date output into customized display strings
SELECT invoice_date, STRFTIME('%d/%m/%Y %H:%M', invoice_date) AS custom_formatted_ts FROM billing_invoices;

-- Example 20: Comprehensive data cleaning and formatting query combining string, math, and date functions
SELECT contact_id,
       UPPER(TRIM(last_name)) || ', ' || UPPER(TRIM(first_name)) AS full_name_official,
       LOWER(TRIM(email_address)) AS clean_email,
       ABS(ROUND(account_balance, 2)) AS clean_balance,
       STRFTIME('%Y-%m-%d', registration_date) AS formatted_reg_date
FROM customer_contacts;
