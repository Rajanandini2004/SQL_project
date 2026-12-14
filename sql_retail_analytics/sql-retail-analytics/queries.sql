-- Q: Revenue by product category
SELECT p.category,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON p.product_id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- Q: Top 3 customers by total spend
SELECT c.name,
       c.city,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS total_spent
FROM customers c
JOIN orders o       ON o.customer_id = c.customer_id
JOIN order_items oi ON oi.order_id   = o.order_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 3;

-- Q: Monthly revenue trend
SELECT strftime('%Y-%m', o.order_date)            AS month,
       COUNT(DISTINCT o.order_id)                 AS orders,
       ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM orders o
JOIN order_items oi ON oi.order_id = o.order_id
GROUP BY month
ORDER BY month;

-- Q: Customers who never placed an order
SELECT c.name,
       c.city
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.customer_id
WHERE o.order_id IS NULL;

-- Q: Best-selling product per category (by units sold)
WITH unit_sales AS (
    SELECT p.category,
           p.name,
           SUM(oi.quantity) AS units
    FROM order_items oi
    JOIN products p ON p.product_id = oi.product_id
    GROUP BY p.product_id
),
ranked AS (
    SELECT category,
           name,
           units,
           ROW_NUMBER() OVER (PARTITION BY category ORDER BY units DESC) AS rn
    FROM unit_sales
)
SELECT category, name, units
FROM ranked
WHERE rn = 1
ORDER BY category;
