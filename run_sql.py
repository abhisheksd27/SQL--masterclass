#!/usr/bin/env python3
"""
SQL Masterclass CLI Runner
Executes SQL schema and example scripts using Python's built-in SQLite engine.

Usage:
  python3 run_sql.py <module_directory_or_sql_file>
  python3 run_sql.py 01_sql_basics_and_architecture
  python3 run_sql.py 01_sql_basics_and_architecture/examples.sql
"""

import sys
import os
import sqlite3
import re

def execute_sql_file(cursor, filepath):
    if not os.path.exists(filepath):
        print(f"[-] File not found: {filepath}")
        return False

    print(f"\n[+] Executing SQL File: {os.path.basename(filepath)}")
    print("=" * 60)

    with open(filepath, 'r', encoding='utf-8') as f:
        content = f.read()

    # Split statements by semicolon while ignoring comments
    statements = [stmt.strip() for stmt in content.split(';') if stmt.strip()]

    for idx, stmt in enumerate(statements, 1):
        # Extract title comment if present
        comments = re.findall(r'^\s*--\s*(.*)$', stmt, re.MULTILINE)
        statement_title = comments[0] if comments else f"Query {idx}"

        # Clean statement for execution
        lines = [line for line in stmt.split('\n') if not line.strip().startswith('--')]
        clean_stmt = ' '.join(lines).strip()

        if not clean_stmt:
            continue

        print(f"\n---> {statement_title}")
        print(f"SQL: {clean_stmt[:120]}{'...' if len(clean_stmt) > 120 else ''}")

        try:
            cursor.execute(clean_stmt)
            if cursor.description:
                columns = [col[0] for col in cursor.description]
                rows = cursor.fetchall()

                # Calculate column widths
                col_widths = [len(col) for col in columns]
                for row in rows:
                    for i, val in enumerate(row):
                        col_widths[i] = max(col_widths[i], len(str(val) if val is not None else "NULL"))

                # Print header
                header = " | ".join(f"{col:<{col_widths[i]}}" for i, col in enumerate(columns))
                divider = "-+-".join("-" * col_widths[i] for i in range(len(columns)))
                print(header)
                print(divider)

                # Print rows
                for row in rows:
                    row_str = " | ".join(f"{(str(val) if val is not None else 'NULL'):<{col_widths[i]}}" for i, val in enumerate(row))
                    print(row_str)
                print(f"({len(rows)} row{'s' if len(rows) != 1 else ''} returned)")
            else:
                print(f"(Statement executed successfully. Affected rows: {cursor.rowcount})")
        except sqlite3.Error as e:
            print(f"[!] SQLite Error: {e}")

    return True

def main():
    if len(sys.argv) < 2:
        print("Usage: python3 run_sql.py <module_dir_or_sql_file>")
        sys.exit(1)

    target = sys.argv[1]
    conn = sqlite3.connect(":memory:")
    cursor = conn.cursor()

    if os.path.isdir(target):
        schema_file = os.path.join(target, "schema.sql")
        examples_file = os.path.join(target, "examples.sql")
        
        if os.path.exists(schema_file):
            execute_sql_file(cursor, schema_file)
        if os.path.exists(examples_file):
            execute_sql_file(cursor, examples_file)
    elif os.path.isfile(target):
        dir_path = os.path.dirname(target)
        schema_file = os.path.join(dir_path, "schema.sql")
        if os.path.exists(schema_file) and target != schema_file:
            execute_sql_file(cursor, schema_file)
        execute_sql_file(cursor, target)
    else:
        print(f"[-] Invalid target: {target}")
        sys.exit(1)

    conn.close()

if __name__ == "__main__":
    main()
