# Module 03: Data Manipulation Language (DML) & Row Mutations

## 1. Overview of Data Manipulation Language (DML)
Data Manipulation Language (DML) consists of SQL statements used to insert, modify, update, and delete row data within database tables. Unlike DDL operations that alter schema definitions, DML modifies the state of the data itself while strictly adhering to table constraints.

### Core DML Operations:
- `INSERT`: Adds new rows into a table.
- `UPDATE`: Modifies existing row values in a table.
- `DELETE`: Removes specific rows based on predicates.
- `MERGE` / `UPSERT`: Conditionally inserts or updates rows depending on key existence.

---

## 2. Row Insertion (`INSERT INTO`) Strategies

### A. Basic Single-Row Insertion:
```sql
INSERT INTO customers (first_name, last_name, email)
VALUES ('John', 'Doe', 'john.doe@example.com');
```

### B. Multi-Row Batch Insertion:
Batch inserting multiple tuple rows in a single query is significantly faster than executing individual single-row inserts due to reduced transaction log flushing overhead.
```sql
INSERT INTO customers (first_name, last_name, email) VALUES 
('Alice', 'Smith', 'alice@example.com'),
('Bob', 'Jones', 'bob@example.com'),
('Charlie', 'Brown', 'charlie@example.com');
```

### C. `INSERT INTO ... SELECT` (Subquery Ingestion):
Copies data from one or more existing tables into a target table dynamically.
```sql
INSERT INTO archived_customers (customer_id, full_name, email)
SELECT customer_id, (first_name || ' ' || last_name), email 
FROM customers 
WHERE is_active = 0;
```

---

## 3. Data Modification (`UPDATE`) Best Practices

The `UPDATE` statement changes existing column values in matching rows.

```sql
UPDATE table_name
SET column1 = value1, column2 = value2
WHERE condition;
```

> [!WARNING]
> **Omitting the `WHERE` clause**: If you omit the `WHERE` clause in an `UPDATE` statement, **every single row in the entire table will be updated**! Always verify predicates using `SELECT` before executing destructive `UPDATE` or `DELETE` statements.

### Conditional `UPDATE` using `CASE`:
Update column values dynamically based on logical rules:
```sql
UPDATE employees
SET salary = CASE 
    WHEN department_id = 1 THEN salary * 1.10
    WHEN department_id = 2 THEN salary * 1.05
    ELSE salary * 1.02
END;
```

---

## 4. Row Deletion (`DELETE FROM`) & Referential Integrity

```sql
DELETE FROM customers 
WHERE is_active = 0 AND last_login_date < '2025-01-01';
```

### Referential Integrity Impact:
If child tables reference parent primary keys via Foreign Keys:
- If `ON DELETE RESTRICT` is configured, deleting a parent row raises a foreign key violation error.
- If `ON DELETE CASCADE` is configured, child rows are deleted automatically.
- If `ON DELETE SET NULL` is configured, child foreign key values become `NULL`.

---

## 5. UPSERT Semantics across SQL Engines

An **UPSERT** operation attempts to insert a record. If a unique key collision occurs, it catches the conflict and performs an update instead.

### SQLite / PostgreSQL Syntax (`ON CONFLICT DO UPDATE`):
```sql
INSERT INTO product_inventory (sku, quantity)
VALUES ('SKU-100', 50)
ON CONFLICT(sku) 
DO UPDATE SET quantity = product_inventory.quantity + EXCLUDED.quantity;
```

### MySQL Syntax (`ON DUPLICATE KEY UPDATE`):
```sql
INSERT INTO product_inventory (sku, quantity)
VALUES ('SKU-100', 50)
ON DUPLICATE KEY UPDATE quantity = quantity + VALUES(quantity);
```

### Standard ANSI SQL Syntax (`MERGE INTO`):
```sql
MERGE INTO target_table T
USING source_table S
ON (T.id = S.id)
WHEN MATCHED THEN
    UPDATE SET T.name = S.name
WHEN NOT MATCHED THEN
    INSERT (id, name) VALUES (S.id, S.name);
```
