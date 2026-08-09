# Module 10: Built-in Functions & Data Formatting - Practice Questions & Solutions

This document contains **16 practice questions** focused on string manipulation, numeric transformations, date/time calculations, and explicit type casting.

---

## 🟢 Basic Level Questions

### Q1: Cleaning Outer Whitespace
**Question**: Write a query to trim leading and trailing spaces from `first_name` and convert it to title case (lowercase with uppercase first letter emulation).

**Solution**:
```sql
SELECT UPPER(SUBSTR(TRIM(first_name), 1, 1)) || LOWER(SUBSTR(TRIM(first_name), 2)) AS formatted_name 
FROM customer_contacts;
```
**Explanation**:
- Combines `TRIM`, `UPPER`, `LOWER`, and `SUBSTR` to standardize name formatting.

---

### Q2: Extracting Domain Names from Emails
**Question**: Write a query to extract the domain portion (everything after `@`) from `email_address`.

**Solution**:
```sql
SELECT email_address, 
       SUBSTR(email_address, INSTR(email_address, '@') + 1) AS domain_name 
FROM customer_contacts;
```
**Explanation**:
- `INSTR(email_address, '@')` locates the `@` symbol index; `SUBSTR` extracts all remaining trailing characters.

---

### Q3: Measuring Character Length
**Question**: Find all customer contacts whose cleaned email address length is greater than 20 characters.

**Solution**:
```sql
SELECT first_name, email_address 
FROM customer_contacts 
WHERE LENGTH(TRIM(email_address)) > 20;
```
**Explanation**:
- `LENGTH(TRIM(email_address))` measures string character counts after stripping whitespace.

---

### Q4: Rounding Currency Values
**Question**: Display `account_balance` rounded to 1 decimal place.

**Solution**:
```sql
SELECT account_balance, ROUND(account_balance, 1) AS rounded_bal 
FROM customer_contacts;
```
**Explanation**:
- `ROUND(val, 1)` rounds floating point values to one decimal digit.

---

### Q5: Current Timestamp Comparison
**Question**: Retrieve all invoices where `due_date` is earlier than the current date (`DATE('now')`).

**Solution**:
```sql
SELECT invoice_id, due_date, amount_due 
FROM billing_invoices 
WHERE due_date < DATE('now');
```
**Explanation**:
- Compares column `due_date` against dynamic system date function `DATE('now')`.

---

## 🟡 Intermediate Level Questions

### Q6: Formatting Phone Numbers
**Question**: Strip all non-numeric characters (`-`, `.`, `(`, `)`, spaces) from `raw_phone` to format it as a 10-digit number.

**Solution**:
```sql
SELECT raw_phone, 
       REPLACE(REPLACE(REPLACE(REPLACE(REPLACE(raw_phone, ' ', ''), '(', ''), ')', ''), '-', ''), '.', '') AS clean_phone 
FROM customer_contacts 
WHERE raw_phone IS NOT NULL;
```
**Explanation**:
- Chains `REPLACE()` calls iteratively to remove punctuation characters.

---

### Q7: Date Difference Calculations (Days Overdue)
**Question**: For paid invoices, calculate how many days elapsed between `invoice_date` and `paid_date`.

**Solution**:
```sql
SELECT invoice_id, invoice_date, paid_date, 
       ROUND(JULIANDAY(paid_date) - JULIANDAY(invoice_date), 1) AS days_to_pay 
FROM billing_invoices 
WHERE paid_date IS NOT NULL;
```
**Explanation**:
- `JULIANDAY()` converts timestamps to fractional Julian days; subtraction yields day difference.

---

### Q8: Truncating Dates to Month Start
**Question**: Group all billing invoices by their invoice month (start of month date) and calculate monthly revenue.

**Solution**:
```sql
SELECT DATE(invoice_date, 'start of month') AS invoice_month, 
       SUM(amount_due) AS total_monthly_invoiced 
FROM billing_invoices 
GROUP BY DATE(invoice_date, 'start of month');
```
**Explanation**:
- `DATE(invoice_date, 'start of month')` truncates timestamps to `YYYY-MM-01` for monthly grouping.

---

### Q9: Masking Sensitive Data (PII Data Masking)
**Question**: Write a query to mask email addresses by showing only the first 2 characters followed by `****@domain.com` (e.g., `jo****@example.com`).

**Solution**:
```sql
SELECT email_address, 
       SUBSTR(email_address, 1, 2) || '****@' || SUBSTR(email_address, INSTR(email_address, '@') + 1) AS masked_email 
FROM customer_contacts;
```
**Explanation**:
- Concatenates string prefix, static mask stars, and dynamic extracted domain.

---

### Q10: Adding Fixed Intervals to Dates
**Question**: Calculate a new column `net_60_date` by adding 60 days to `invoice_date`.

**Solution**:
```sql
SELECT invoice_id, invoice_date, 
       DATE(invoice_date, '+60 days') AS net_60_date 
FROM billing_invoices;
```
**Explanation**:
- Uses date modifier `+60 days` to project future expiration dates.

---

## 🔴 Advanced Level Questions

### Q11: Handling Timezone Conversions in ANSI SQL
**Question**: Write an ANSI SQL query to convert a UTC timestamp column `created_at` into `America/New_York` timezone.

**Solution**:
```sql
-- ANSI SQL / PostgreSQL Syntax:
SELECT created_at AT TIME ZONE 'UTC' AT TIME ZONE 'America/New_York' AS est_timestamp 
FROM billing_invoices;
```
**Explanation**:
- `AT TIME ZONE` operators convert UTC timestamps to target regional offsets handling Daylight Saving Time.

---

### Q12: Parsing Unstructured Strings with Regex
**Question**: In PostgreSQL / Oracle, write a function to extract all digits from an unstructured text string using Regular Expressions.

**Solution**:
```sql
-- PostgreSQL Syntax:
SELECT REGEXP_REPLACE(raw_phone, '[^0-9]', '', 'g') AS clean_digits 
FROM customer_contacts;
```
**Explanation**:
- Pattern `[^0-9]` matches any non-digit character globally (`'g'`), stripping non-numeric text in one call.

---

### Q13: Custom Zero-Padding Sequence Identifiers
**Question**: Format integer `contact_id` values as a 6-character string padded with leading zeros (e.g., `1` -> `'000001'`).

**Solution**:
```sql
SELECT contact_id, 
       SUBSTR('000000' || contact_id, -6) AS padded_id 
FROM customer_contacts;
```
**Explanation**:
- Appends 6 leading zeros to `contact_id` and takes the last 6 characters using negative index `-6`.

---

### Q14: Determining Leap Years in SQL
**Question**: Write a boolean expression to determine if a given year integer `2024` is a leap year.

**Solution**:
```sql
SELECT 2024 AS target_year,
       CASE 
         WHEN (2024 % 4 = 0 AND 2024 % 100 != 0) OR (2024 % 400 = 0) THEN 1 
         ELSE 0 
       END AS is_leap_year;
```
**Explanation**:
- Evaluates leap year divisibility rules: divisible by 4 and not 100, unless divisible by 400.

---

### Q15: Finding Day of Week Names
**Question**: Write a query to display the day of week name (e.g., 'Monday', 'Tuesday') for `invoice_date`.

**Solution**:
```sql
SELECT invoice_date, 
       CASE STRFTIME('%w', invoice_date)
           WHEN '0' THEN 'Sunday'
           WHEN '1' THEN 'Monday'
           WHEN '2' THEN 'Tuesday'
           WHEN '3' THEN 'Wednesday'
           WHEN '4' THEN 'Thursday'
           WHEN '5' THEN 'Friday'
           WHEN '6' THEN 'Saturday'
       END AS day_name 
FROM billing_invoices;
```
**Explanation**:
- `STRFTIME('%w')` returns numerical day index (0-6), mapped to day names via `CASE`.

---

### Q16: Calculating Exact Age in Years
**Question**: Calculate an individual's exact age in completed years given their `birth_date = '1995-08-25'` and current date `'2026-08-09'`.

**Solution**:
```sql
SELECT '1995-08-25' AS birth_date,
       (CAST(STRFTIME('%Y', '2026-08-09') AS INT) - CAST(STRFTIME('%Y', '1995-08-25') AS INT)) -
       (CASE WHEN STRFTIME('%m%d', '2026-08-09') < STRFTIME('%m%d', '1995-08-25') THEN 1 ELSE 0 END) AS exact_age_years;
```
**Explanation**:
- Subtracts birth year from current year and adjusts by -1 if birthday month/day has not yet occurred this year.
