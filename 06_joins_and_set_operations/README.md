# Module 06: Relational Joins & Set Operations

## 1. Relational Joins Overview
A **Join** combines columns from one or more tables based on a logical relationship between common columns (typically Primary Key <-> Foreign Key).

### The Logical Join Types:

1. **`INNER JOIN`**: Returns only rows that have matching values in **BOTH** tables.
2. **`LEFT OUTER JOIN` (or `LEFT JOIN`)**: Returns **ALL** rows from the left table, along with matching rows from the right table. Non-matching right columns are filled with `NULL`.
3. **`RIGHT OUTER JOIN` (or `RIGHT JOIN`)**: Returns **ALL** rows from the right table, along with matching rows from the left table.
4. **`FULL OUTER JOIN`**: Returns rows when there is a match in **EITHER** left or right table. Unmatched columns are filled with `NULL`.
5. **`CROSS JOIN`**: Produces a Cartesian product (every row in table A matched with every row in table B).
6. **`SELF JOIN`**: Joins a table to itself (useful for organizational hierarchies or sequence comparisons).

---

## 2. Join Execution Mechanics & Venn Diagrams

```
   INNER JOIN            LEFT JOIN            RIGHT JOIN           FULL JOIN
     ( A ∩ B )             ( A )                ( B )             ( A ∪ B )
    ┌───┬───┐            ┌───┬───┐            ┌───┬───┐            ┌───┬───┐
    │   │█│ │            │███│█│ │            │   │█│█│            │███│█│█│
    └───┴───┘            └───┴───┘            └───┴───┘            └───┴───┘
```

### Advanced Join Pattern: Anti-Joins & Semi-Joins
- **Anti-Join (`LEFT JOIN ... WHERE right.id IS NULL`)**: Finds rows in Table A that have **NO match** in Table B.
- **Semi-Join (`EXISTS (SELECT 1 FROM B WHERE A.id = B.id)`)**: Returns rows from Table A if a matching row exists in Table B, without duplicating rows if Table B has multiple matches.

---

## 3. Physical Join Algorithms in Database Engines

Understanding physical join execution helps optimize query performance:

1. **Nested Loop Join**: For every row in Table A, scans Table B. Excellent when Table A is small and Table B has a B-Tree index on join keys.
2. **Hash Join**: Builds an in-memory hash table on the smaller table and probes it with the larger table. Fast for large un-indexed tables.
3. **Sort-Merge Join**: Sorts both tables by join keys and merges them in a single pass. Preferred when data is already sorted.

---

## 4. Set Operations (`UNION`, `INTERSECT`, `EXCEPT`)

Set operators combine the **result sets** of two or more independent `SELECT` queries vertically.

```
       UNION / UNION ALL                INTERSECT                 EXCEPT / MINUS
       Combine Results             Common to Both Queries       In Query 1 NOT Query 2
```

### Strict Rules for Set Operations:
1. Both `SELECT` queries **MUST** project the exact same number of columns.
2. Corresponding columns **MUST** have compatible data types.
3. Column names in final output are determined by the **first** `SELECT` query.

| Set Operator | Description | Performance Note |
| :--- | :--- | :--- |
| `UNION` | Combines result sets and **removes duplicate rows**. | Requires expensive sorting/deduplication step. |
| `UNION ALL` | Combines result sets **preserving all duplicates**. | Fast; simply appends output buffers. |
| `INTERSECT` | Returns only rows present in **BOTH** queries. | Deduplicates results. |
| `EXCEPT` (or `MINUS`) | Returns rows present in Query 1 that are **NOT** in Query 2. | Deduplicates results. |
