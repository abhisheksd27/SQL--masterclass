# Module 02: Data Definition Language (DDL) & Constraints

## 1. Overview of Data Definition Language (DDL)
Data Definition Language (DDL) consists of SQL statements used to define, alter, and manage database schema structures (tables, views, indexes, schemas, sequences). Unlike DML operations, DDL commands auto-commit in most relational databases (such as MySQL and Oracle) and modify the system catalog directly.

### Primary DDL Commands:
- `CREATE`: Instantiates new database objects (tables, views, indexes).
- `ALTER`: Modifies the structure of existing database objects (adding/dropping/modifying columns or constraints).
- `DROP`: Permanently removes database objects along with their data and structure.
- `TRUNCATE`: Quickly removes all rows from a table while preserving its structure and constraints.
- `RENAME`: Renames an existing object.

---

## 2. Table Creation (`CREATE TABLE`) Syntax & Naming Rules

```sql
CREATE TABLE table_name (
    column1 data_type column_constraint,
    column2 data_type column_constraint,
    ...,
    table_constraint
);
```

### Table & Column Naming Rules:
1. Must begin with a letter or underscore (`_`).
2. Should contain only alphanumeric characters and underscores (`a-z`, `0-9`, `_`).
3. Must not be a reserved SQL keyword unless enclosed in quotes (e.g., `"select"` or `` `select` ``).
4. Names should be descriptive, plural or singular by convention (e.g., `customers`, `orders`).

---

## 3. SQL Table Constraints Deep Dive

Constraints enforce **data integrity** rules at the database engine level.

| Constraint | Type | Description |
| :--- | :--- | :--- |
| `PRIMARY KEY` | Column / Table | Uniquely identifies each row in a table. Implies `NOT NULL` and `UNIQUE`. Only ONE Primary Key per table. |
| `FOREIGN KEY` | Column / Table | Enforces referential integrity by linking columns to another table's Primary Key. |
| `UNIQUE` | Column / Table | Guarantees that all values in a column or set of columns are distinct. Allows `NULL` unless specified. |
| `NOT NULL` | Column | Prevents inserting `NULL` (empty/unknown) values into the column. |
| `CHECK` | Column / Table | Evaluates a Boolean expression; rejects row insertion/update if expression evaluates to `FALSE`. |
| `DEFAULT` | Column | Assigns a default literal or function value when no value is specified during `INSERT`. |

### Composite Primary & Unique Keys:
A constraint defined over multiple columns:
```sql
CREATE TABLE order_items (
    order_id INT,
    item_id INT,
    quantity INT CHECK(quantity > 0),
    PRIMARY KEY (order_id, item_id)
);
```

---

## 4. Foreign Key Referential Integrity & CASCADE Actions

When a Foreign Key references a parent table, `ON DELETE` and `ON UPDATE` clauses govern what happens to child rows when a parent row is modified or deleted:

1. `ON DELETE RESTRICT` / `NO ACTION` (Default): Prevents deletion of a parent row if child rows reference it.
2. `ON DELETE CASCADE`: Automatically deletes all child rows when the referenced parent row is deleted.
3. `ON DELETE SET NULL`: Sets the child foreign key column to `NULL` when parent row is deleted.
4. `ON DELETE SET DEFAULT`: Sets child foreign key column to its `DEFAULT` value.

---

## 5. Schema Alteration (`ALTER TABLE`)

- **Add Column**: `ALTER TABLE products ADD COLUMN description TEXT DEFAULT 'N/A';`
- **Drop Column**: `ALTER TABLE products DROP COLUMN description;`
- **Rename Column**: `ALTER TABLE products RENAME COLUMN name TO product_name;`
- **Rename Table**: `ALTER TABLE products RENAME TO store_products;`

---

## 6. `TRUNCATE TABLE` vs `DROP TABLE` vs `DELETE FROM`

| Aspect | `DELETE FROM table` | `TRUNCATE TABLE table` | `DROP TABLE table` |
| :--- | :--- | :--- | :--- |
| **Operation Type** | DML | DDL | DDL |
| **Space Deallocation** | Keeps allocated pages | Deallocates data pages | Frees all structure & space |
| **WHERE Clause** | Supported | Not supported | Not supported |
| **Performance** | Slow (logs row-by-row) | Fast (minimal logging) | Fast |
| **Rollback Capability** | Yes (inside transaction) | Depends on engine | Depends on engine |
| **Structure Preserved** | Yes | Yes | No |
