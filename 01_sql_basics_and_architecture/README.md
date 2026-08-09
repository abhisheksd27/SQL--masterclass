# Module 01: SQL Basics, Relational Architecture, & Data Types

## 1. Introduction to Databases & Relational Model
A **Database** is an organized collection of structured data stored electronically in a computer system. 
A **Relational Database Management System (RDBMS)** manages data based on the relational model introduced by Edgar F. Codd in 1970.

### Core Concepts of the Relational Model:
- **Table (Relation)**: A two-dimensional grid consisting of named columns and rows of data.
- **Row (Tuple/Record)**: A single, horizontal data entry representing a unique item or entity.
- **Column (Attribute/Field)**: A vertical entity containing specific data of a single data type for every record.
- **Primary Key (PK)**: A column or set of columns that uniquely identifies each row in a table. Must be `UNIQUE` and `NOT NULL`.
- **Foreign Key (FK)**: A column that establishes a link/relationship between data in two tables, referencing the Primary Key of another table.
- **Schema**: The logical design and structure of the database (tables, views, indexes, relationships).

---

## 2. RDBMS vs. NoSQL Databases

| Feature | Relational Databases (RDBMS) | NoSQL Databases |
| :--- | :--- | :--- |
| **Data Model** | Tables (Rows & Columns) | Key-Value, Document, Column-Family, Graph |
| **Schema** | Rigid, predefined fixed schema | Dynamic, flexible, schema-less |
| **ACID Compliance** | High (Strong consistency guarantees) | Eventual consistency (BASE model) |
| **Scaling** | Vertical scaling (Scale-up: more CPU/RAM) | Horizontal scaling (Scale-out: sharding across nodes) |
| **Query Language** | Structured Query Language (SQL) | Database-specific APIs / JSON queries |
| **Examples** | PostgreSQL, MySQL, SQLite, Oracle, SQL Server | MongoDB, Cassandra, Redis, DynamoDB |

---

## 3. SQL Architecture & Statement Categories

SQL (Structured Query Language) is divided into 5 main sub-languages based on functionality:

1. **DQL (Data Query Language)**: Used to retrieve data.
   - Keywords: `SELECT`
2. **DDL (Data Definition Language)**: Used to define and modify database structures.
   - Keywords: `CREATE`, `ALTER`, `DROP`, `TRUNCATE`, `RENAME`
3. **DML (Data Manipulation Language)**: Used to manipulate data within tables.
   - Keywords: `INSERT`, `UPDATE`, `DELETE`, `MERGE`
4. **DCL (Data Control Language)**: Used to manage permissions and security.
   - Keywords: `GRANT`, `REVOKE`
5. **TCL (Transaction Control Language)**: Used to manage database transactions.
   - Keywords: `COMMIT`, `ROLLBACK`, `SAVEPOINT`

---

## 4. SQL Syntax Rules & Conventions

- **Case Insensitivity**: SQL keywords are case-insensitive (`SELECT` is the same as `select`), but by universal convention, **KEYWORDS are written in UPPERCASE**, and table/column names in `snake_case`.
- **Semicolons**: Used to terminate SQL statements. Mandatory in multi-statement scripts.
- **Identifiers**: Names of tables, columns, and databases. Cannot start with numbers or match reserved keywords unless quoted (e.g., `"user"` or `` `user` ``).
- **Comments**:
  - Single-line comments: `-- comment text`
  - Multi-line comments: `/* comment text */`

---

## 5. SQL Data Types Overview

Data types enforce domain integrity by restricting what kind of data can be stored in a column.

### A. Numeric Data Types
- `INTEGER` / `INT`: Whole numbers (4 bytes, range: -2,147,483,648 to 2,147,483,647).
- `BIGINT`: Large whole numbers (8 bytes).
- `SMALLINT`: Small whole numbers (2 bytes).
- `DECIMAL(p, s)` / `NUMERIC(p, s)`: Exact numeric precision where `p` is total digits (precision) and `s` is scale (digits after decimal). Ideal for currency.
- `FLOAT` / `REAL` / `DOUBLE PRECISION`: Approximate floating-point numbers.

### B. String / Character Data Types
- `CHAR(n)`: Fixed-length character string of length `n`. Padded with spaces if shorter.
- `VARCHAR(n)` / `TEXT`: Variable-length character string up to max length `n`. `TEXT` allows unbounded strings.

### C. Date & Time Data Types
- `DATE`: Stores date only (`YYYY-MM-DD`).
- `TIME`: Stores time of day (`HH:MM:SS`).
- `TIMESTAMP` / `DATETIME`: Stores date and time (`YYYY-MM-DD HH:MM:SS`).
- `TIMESTAMP WITH TIME ZONE` (TIMESTAMPTZ): Preserves UTC offset.

### D. Boolean & Special Data Types
- `BOOLEAN`: Stores `TRUE`, `FALSE`, or `NULL` (unknown).
- `BLOB` / `BYTEA`: Binary data (images, files).
- `JSON` / `JSONB`: Structured JSON document format.

---

## 6. Execution Order of SQL Queries

Even though you write a query starting with `SELECT`, the database engine executes clauses in a strict logical processing order:

1. **`FROM` / `JOIN`**: Determine the tables and join matching rows.
2. **`WHERE`**: Filter individual rows before grouping.
3. **`GROUP BY`**: Aggregate rows into summary groups.
4. **`HAVING`**: Filter summary groups after aggregation.
5. **`SELECT`**: Compute expressions, aliases, and select specific columns.
6. **`DISTINCT`**: Deduplicate resulting rows.
7. **`ORDER BY`**: Sort final result set.
8. **`LIMIT` / `OFFSET`**: Restrict the number of output rows.
