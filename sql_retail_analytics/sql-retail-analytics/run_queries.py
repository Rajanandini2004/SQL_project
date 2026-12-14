"""Builds an in-memory SQLite database and runs every query in queries.sql."""
import sqlite3
from pathlib import Path

BASE = Path(__file__).parent


def print_table(title, columns, rows):
    print(f"\n{title}")
    print("-" * len(title))
    if not rows:
        print("(no rows)")
        return
    table = [list(map(str, columns))]
    table += [["" if v is None else str(v) for v in row] for row in rows]
    widths = [max(len(row[i]) for row in table) for i in range(len(columns))]
    for idx, row in enumerate(table):
        print("  ".join(cell.ljust(widths[i]) for i, cell in enumerate(row)))
        if idx == 0:
            print("  ".join("-" * w for w in widths))


def main():
    conn = sqlite3.connect(":memory:")
    conn.executescript((BASE / "schema.sql").read_text(encoding="utf-8"))
    conn.executescript((BASE / "seed.sql").read_text(encoding="utf-8"))
    print("Database created and seeded with sample data.")

    blocks = (BASE / "queries.sql").read_text(encoding="utf-8").split("-- Q:")[1:]
    for block in blocks:
        title, _, sql = block.partition("\n")
        cursor = conn.execute(sql)
        columns = [col[0] for col in cursor.description]
        print_table(title.strip(), columns, cursor.fetchall())

    conn.close()


if __name__ == "__main__":
    main()
