# Retail Sales Analytics (SQL)

A small retail database (customers, products, orders, order items) built on
SQLite, with analytical SQL queries. A Python runner creates the database,
loads sample data and prints the result of every query as a table.

## Files
- `schema.sql`    - table definitions with keys and constraints
- `seed.sql`      - sample data
- `queries.sql`   - analytical queries (each starts with `-- Q:` and a title)
- `run_queries.py`- runs everything and prints results

## Run in VS Code
1. Open the `sql-retail-analytics` folder in VS Code.
2. Open `run_queries.py` and click Run, or in the terminal:

```
python run_queries.py
```

Requires Python 3.9+ only (sqlite3 is part of the standard library).

## Optional: explore interactively
Install the "SQLite Viewer" or "SQLite" extension in VS Code, then run
`schema.sql` and `seed.sql` against a `.db` file, and run queries from
`queries.sql` directly.

## Queries included
1. Revenue by product category
2. Top 3 customers by total spend
3. Monthly revenue trend
4. Customers who never placed an order (LEFT JOIN)
5. Best-selling product per category (window function ROW_NUMBER)
