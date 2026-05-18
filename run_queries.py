#!/usr/bin/env python3
"""Execute all SQL queries against the sales database and display results."""

import os
import sqlite3
import glob

DB_PATH = os.path.join(os.path.dirname(__file__), "sales.db")
SCHEMA_PATH = os.path.join(os.path.dirname(__file__), "schema.sql")
SEED_PATH = os.path.join(os.path.dirname(__file__), "seed_data.sql")
QUERIES_DIR = os.path.join(os.path.dirname(__file__), "queries")


def setup_database(conn):
    with open(SCHEMA_PATH) as f:
        conn.executescript(f.read())
    with open(SEED_PATH) as f:
        conn.executescript(f.read())


def format_table(headers, rows, max_rows=10):
    display_rows = rows[:max_rows]
    all_data = [headers] + [[str(v) for v in row] for row in display_rows]
    col_widths = [max(len(row[i]) for row in all_data) for i in range(len(headers))]

    def fmt_row(row):
        return "| " + " | ".join(v.ljust(col_widths[i]) for i, v in enumerate(row)) + " |"

    sep = "+-" + "-+-".join("-" * w for w in col_widths) + "-+"
    lines = [sep, fmt_row(headers), sep]
    for row in display_rows:
        lines.append(fmt_row([str(v) for v in row]))
    lines.append(sep)
    if len(rows) > max_rows:
        lines.append(f"  ... and {len(rows) - max_rows} more rows")
    return "\n".join(lines)


def run_all():
    if os.path.exists(DB_PATH):
        os.remove(DB_PATH)

    conn = sqlite3.connect(DB_PATH)
    setup_database(conn)

    query_files = sorted(glob.glob(os.path.join(QUERIES_DIR, "*.sql")))

    for qf in query_files:
        name = os.path.basename(qf)
        with open(qf) as f:
            sql = f.read()

        first_line = sql.strip().split("\n")[0]
        title = first_line.lstrip("- ").strip() if first_line.startswith("--") else name

        print(f"\n{'='*60}")
        print(f"  {name}")
        print(f"  {title}")
        print(f"{'='*60}")

        cursor = conn.execute(sql)
        headers = [desc[0] for desc in cursor.description]
        rows = cursor.fetchall()
        print(format_table(headers, rows))
        print(f"  ({len(rows)} rows total)")

    conn.close()
    print(f"\n{'='*60}")
    print("  All queries executed")
    print(f"{'='*60}")


if __name__ == "__main__":
    run_all()
