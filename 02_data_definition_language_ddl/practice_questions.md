# Module 02: DDL & Constraints - Practice Questions & Solutions

This document contains **16 practice questions** focused on Data Definition Language (DDL), table creation, schema modification, and integrity constraints.

---

## 🟢 Basic Level Questions

### Q1: Table Creation with Constraints
**Question**: Write a DDL statement to create a table named `warehouses` with `warehouse_id` (Primary Key, Auto-increment), `location_name` (Not Null), and `capacity_sqft` (Integer greater than 0).

**Solution**:
```sql
CREATE TABLE warehouses (
    warehouse_id INTEGER PRIMARY KEY AUTOINCREMENT,
    location_name VARCHAR(100) NOT NULL,
    capacity_sqft INTEGER CHECK(capacity_sqft > 0)
);
```
**Explanation**:
- Defines an integer primary key with auto-incrementing surrogate keys.
- Enforces `NOT NULL` on `location_name` and a `CHECK` constraint restricting square footage to positive values.

---

### Q2: Adding Columns to Existing Tables
**Question**: Add a column named `manager_email` of type `VARCHAR(100)` to the `warehouses` table.

**Solution**:
```sql
ALTER TABLE warehouses 
ADD COLUMN manager_email VARCHAR(100);
```
**Explanation**:
- `ALTER TABLE ... ADD COLUMN` modifies table metadata without losing existing rows.

---

### Q3: Dropping Table Safely
**Question**: Write a statement to delete the table `warehouses` if it exists in the database.

**Solution**:
```sql
DROP TABLE IF EXISTS warehouses;
```
**Explanation**:
- `IF EXISTS` prevents raising an execution error if the target table has already been removed or does not exist.

---

### Q4: Renaming Column Names
**Question**: Rename the column `sku` in table `products` to `product_sku`.

**Solution**:
```sql
ALTER TABLE products 
RENAME COLUMN sku TO product_sku;
```
**Explanation**:
- Modern SQL engines support `RENAME COLUMN` directly to refactor attribute identifiers.

---

### Q5: Understanding Default Constraints
**Question**: Create a table `audit_events` with `event_id` (PK), `event_description` (Not Null), and `created_at` defaulting to current timestamp.

**Solution**:
```sql
CREATE TABLE audit_events (
    event_id INTEGER PRIMARY KEY AUTOINCREMENT,
    event_description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
```
**Explanation**:
- `DEFAULT CURRENT_TIMESTAMP` instructs the database engine to supply the server system time automatically if no explicit value is supplied in `INSERT`.

---

## 🟡 Intermediate Level Questions

### Q6: Foreign Key Definition with CASCADE
**Question**: Create a table `inventory_adjustments` containing `adjustment_id` (PK), `product_id` (FK referencing `products`), and `quantity_changed` (Integer). Deleting a product must automatically delete all its associated adjustments.

**Solution**:
```sql
CREATE TABLE inventory_adjustments (
    adjustment_id INTEGER PRIMARY KEY AUTOINCREMENT,
    product_id INTEGER NOT NULL,
    quantity_changed INTEGER NOT NULL,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);
```
**Explanation**:
- `ON DELETE CASCADE` propagates parent record deletion down to child dependency rows.

---

### Q7: Composite Primary Keys
**Question**: Design a table `employee_skills` linking `employee_id` and `skill_id`. Ensure an employee cannot have the exact same skill listed twice.

**Solution**:
```sql
CREATE TABLE employee_skills (
    employee_id INTEGER NOT NULL,
    skill_id INTEGER NOT NULL,
    proficiency_level VARCHAR(20) DEFAULT 'INTERMEDIATE',
    PRIMARY KEY (employee_id, skill_id)
);
```
**Explanation**:
- A composite primary key `(employee_id, skill_id)` guarantees uniqueness across the pair of columns.

---

### Q8: Composite UNIQUE Constraints
**Question**: Create a table `store_inventory` with `store_id`, `product_id`, and `stock_level`. Ensure that each product can only appear once per store.

**Solution**:
```sql
CREATE TABLE store_inventory (
    inventory_id INTEGER PRIMARY KEY AUTOINCREMENT,
    store_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    stock_level INTEGER DEFAULT 0 CHECK(stock_level >= 0),
    CONSTRAINT unique_store_product UNIQUE (store_id, product_id)
);
```
**Explanation**:
- Named table constraint `CONSTRAINT unique_store_product UNIQUE (store_id, product_id)` prevents duplicate inventory records for the same store-product combination.

---

### Q9: Multi-Column CHECK Constraints
**Question**: Create a `promotions` table with `promo_id`, `start_date`, and `end_date`. Enforce a rule that `end_date` must always be after `start_date`.

**Solution**:
```sql
CREATE TABLE promotions (
    promo_id INTEGER PRIMARY KEY AUTOINCREMENT,
    promo_name VARCHAR(50) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE NOT NULL,
    CHECK(end_date >= start_date)
);
```
**Explanation**:
- Table-level `CHECK(end_date >= start_date)` evaluates temporal ordering across multiple columns.

---

### Q10: Schema Ingestion via CTAS
**Question**: Create a table named `expensive_electronics` containing all columns from `products` where `category_id = 1` and `price > 50.00`.

**Solution**:
```sql
CREATE TABLE expensive_electronics AS
SELECT * 
FROM products 
WHERE category_id = 1 AND price > 50.00;
```
**Explanation**:
- `CREATE TABLE AS SELECT` (CTAS) copies both schema structure and row data resulting from the query into a brand new table.

---

## 🔴 Advanced Level Questions

### Q11: SET NULL Foreign Key Actions
**Question**: Explain why setting a Foreign Key to `ON DELETE SET NULL` requires the foreign key column to allow `NULL` values. Write the DDL snippet.

**Solution**:
```sql
CREATE TABLE product_catalogs (
    catalog_id INTEGER PRIMARY KEY AUTOINCREMENT,
    featured_product_id INTEGER NULL, -- MUST allow NULL
    catalog_title VARCHAR(100) NOT NULL,
    FOREIGN KEY (featured_product_id) REFERENCES products(product_id) ON DELETE SET NULL
);
```
**Explanation**:
- If `featured_product_id` were defined as `NOT NULL`, executing `ON DELETE SET NULL` on parent deletion would trigger a constraint violation, failing the operation.

---

### Q12: DDL Transaction Behavior Analysis
**Question**: In databases like PostgreSQL, DDL can be executed inside transactions, whereas in MySQL, DDL causes an implicit commit. Compare `TRUNCATE` and `DELETE FROM` regarding rollback capabilities.

**Solution**:
- `DELETE FROM table`: DML statement. Logs individual row deletions in transaction logs; 100% rollable via `ROLLBACK`.
- `TRUNCATE TABLE`: DDL statement. Deallocates data pages directly. In MySQL/Oracle, it causes immediate implicit commit (cannot rollback). In PostgreSQL/SQLite, it can be rolled back if run inside an explicit transaction block.

---

### Q13: Table Renaming & Foreign Key Consistency
**Question**: If you rename a referenced parent table using `ALTER TABLE parent_name RENAME TO new_parent_name`, what happens to foreign key references in child tables?

**Solution**:
- In modern RDBMS (PostgreSQL, SQLite, SQL Server), foreign key references are tracked internally by object ID/OID. The database automatically updates metadata references to reflect `new_parent_name`.

---

### Q14: Disabling Constraint Checking for Bulk Loads
**Question**: Write the SQLite PRAGMA command to temporarily disable Foreign Key constraint enforcement during bulk schema maintenance.

**Solution**:
```sql
PRAGMA foreign_keys = OFF;
-- Perform maintenance / DDL schema structural refactoring
PRAGMA foreign_keys = ON;
```
**Explanation**:
- Disabling constraints speeds up massive bulk operations; re-enabling reinstates runtime referential integrity enforcement.

---

### Q15: Defining Auto-Updating Timestamp Columns
**Question**: In ANSI SQL / PostgreSQL, how do you enforce automatic update timestamps on row updates versus `DEFAULT CURRENT_TIMESTAMP` at row creation?

**Solution**:
- At DDL creation: `created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP`.
- On row updates: Standard DDL does not auto-update timestamps on `UPDATE` (except MySQL `ON UPDATE CURRENT_TIMESTAMP`). In ANSI SQL / PostgreSQL / SQLite, an `AFTER UPDATE` or `BEFORE UPDATE` trigger must be created to set `updated_at = CURRENT_TIMESTAMP`.

---

### Q16: Inspecting Database DDL System Catalogs
**Question**: Write an ANSI-compliant query to retrieve all table names created in the current schema from the `INFORMATION_SCHEMA`.

**Solution**:
```sql
SELECT table_schema, table_name, table_type 
FROM information_schema.tables 
WHERE table_schema NOT IN ('information_schema', 'pg_catalog');
```
**Explanation**:
- `INFORMATION_SCHEMA.TABLES` is the ANSI SQL standard system view providing metadata on all database objects.
