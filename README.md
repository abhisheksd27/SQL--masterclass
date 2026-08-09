# Complete SQL Masterclass: Structured Curriculum & Hands-On Repository

Welcome to the ultimate, comprehensive SQL Masterclass repository. This repository covers every fundamental, intermediate, and advanced topic in Structured Query Language (SQL), relational database architecture, and database engineering.

---

## 🎯 Repository Design & Features

Each of the **16 topic modules** in this repository is designed with maximum depth:
1. 📚 **Structured Concept Notes (`README.md`)**: Comprehensive theory explaining every single keyword, syntax rule, edge case, and database engine nuance (ANSI SQL, PostgreSQL, MySQL, SQLite, T-SQL).
2. 🗄️ **Executable Schemas (`schema.sql`)**: Self-contained tables, constraints, and rich seed data for immediate hands-on practice.
3. ⚡ **20 Annotated Example Scripts (`examples.sql`)**: 20 distinct, fully runnable queries ranging from beginner syntax to expert optimizations, with detailed line-by-line breakdowns.
4. ❓ **15+ Practice Questions & Answers (`practice_questions.md`)**: Real-world interview and industry problems (Basic, Intermediate, Advanced) complete with full SQL solutions, step-by-step logic explanations, and expected outputs.
5. 🛠️ **CLI SQL Runner (`run_sql.py`)**: Embedded Python tool to run any module's schema and examples with formatted terminal output.

---

## 🗺️ Master Curriculum & Syllabus Index

| Module | Topic Title | Core Concepts Covered |
| :--- | :--- | :--- |
| **[01]** | [`01_sql_basics_and_architecture`](file:///Users/abhishekshankar/SQL/01_sql_basics_and_architecture) | Relational Model, RDBMS vs NoSQL, SQL Syntax Rules, Primitive & Complex Data Types |
| **[02]** | [`02_data_definition_language_ddl`](file:///Users/abhishekshankar/SQL/02_data_definition_language_ddl) | `CREATE`, `ALTER`, `DROP`, `TRUNCATE`, Constraints (`PK`, `FK`, `UNIQUE`, `CHECK`, `DEFAULT`, `CASCADE`) |
| **[03]** | [`03_data_manipulation_language_dml`](file:///Users/abhishekshankar/SQL/03_data_manipulation_language_dml) | `INSERT`, Bulk Loading, `UPDATE`, `DELETE`, `MERGE` / `UPSERT` (`ON CONFLICT DO UPDATE`) |
| **[04]** | [`04_data_query_language_dql`](file:///Users/abhishekshankar/SQL/04_data_query_language_dql) | `SELECT`, `WHERE`, Logical Operators, `BETWEEN`, `IN`, `LIKE`, `IS NULL`, `ORDER BY`, `LIMIT`/`OFFSET` |
| **[05]** | [`05_aggregation_and_grouping`](file:///Users/abhishekshankar/SQL/05_aggregation_and_grouping) | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX`, `GROUP BY`, `HAVING`, `GROUPING SETS`, `CUBE`, `ROLLUP` |
| **[06]** | [`06_joins_and_set_operations`](file:///Users/abhishekshankar/SQL/06_joins_and_set_operations) | `INNER`, `LEFT`, `RIGHT`, `FULL OUTER`, `CROSS`, `SELF` JOINs, Anti/Semi-Joins, `UNION`, `INTERSECT`, `EXCEPT` |
| **[07]** | [`07_subqueries_and_nested_queries`](file:///Users/abhishekshankar/SQL/07_subqueries_and_nested_queries) | Scalar, Column, & Table Subqueries, Correlated Subqueries, `EXISTS` vs `IN` Performance |
| **[08]** | [`08_common_table_expressions_ctes`](file:///Users/abhishekshankar/SQL/08_common_table_expressions_ctes) | Non-Recursive CTEs, Chained CTEs, Recursive CTEs for Hierarchical & Graph Data |
| **[09]** | [`09_window_functions`](file:///Users/abhishekshankar/SQL/09_window_functions) | `ROW_NUMBER`, `RANK`, `DENSE_RANK`, `NTILE`, `LAG`, `LEAD`, `FIRST_VALUE`, Window Frames (`ROWS`/`RANGE`) |
| **[10]** | [`10_built_in_functions`](file:///Users/abhishekshankar/SQL/10_built_in_functions) | String Functions (`CONCAT`, `SUBSTR`, `REPLACE`), Math Functions, Date & Time (`EXTRACT`, `DATEDIFF`) |
| **[11]** | [`11_conditional_logic_and_nulls`](file:///Users/abhishekshankar/SQL/11_conditional_logic_and_nulls) | `CASE WHEN` (Simple & Searched), `COALESCE`, `NULLIF`, `NVL`, Three-Valued Logic (`TRUE`/`FALSE`/`UNKNOWN`) |
| **[12]** | [`12_views_and_indexes`](file:///Users/abhishekshankar/SQL/12_views_and_indexes) | Simple/Complex Views, Materialized Views, B-Tree & Hash Indexes, `EXPLAIN` Execution Plans |
| **[13]** | [`13_transactions_tcl_concurrency`](file:///Users/abhishekshankar/SQL/13_transactions_tcl_concurrency) | `COMMIT`, `ROLLBACK`, `SAVEPOINT`, ACID Properties, Isolation Levels, Locks & Concurrency Anomalies |
| **[14]** | [`14_stored_procedures_functions_triggers`](file:///Users/abhishekshankar/SQL/14_stored_procedures_functions_triggers) | Stored Procedures (`IN`/`OUT` params), User-Defined Functions (UDFs), Triggers (`BEFORE`/`AFTER`/`INSTEAD OF`) |
| **[15]** | [`15_dcl_and_database_security`](file:///Users/abhishekshankar/SQL/15_dcl_and_database_security) | `GRANT`, `REVOKE`, Role-Based Access Control, Row-Level Security (RLS), Data Masking, SQL Injection |
| **[16]** | [`16_advanced_database_engineering`](file:///Users/abhishekshankar/SQL/16_advanced_database_engineering) | Table Partitioning, JSON Querying, Normalization (1NF-BCNF) vs Denormalization, Dimensional Schemas |

---

## 💻 How to Use This Repository

### Running Examples & Schemas
You can execute any module directly using the included Python CLI tool (`run_sql.py`).

```bash
# Run schema and all 20 examples for Module 01
/usr/bin/python3 run_sql.py 01_sql_basics_and_architecture

# Run a specific SQL file
/usr/bin/python3 run_sql.py 01_sql_basics_and_architecture/examples.sql
```

---

## 🎓 Recommended Learning Path

1. Read the module `README.md` for complete conceptual clarity.
2. Inspect `schema.sql` to understand the data model.
3. Walk through each query in `examples.sql` and run it via `run_sql.py`.
4. Attempt all 15+ practice questions in `practice_questions.md` before revealing the answers.
# SQL--masterclass
