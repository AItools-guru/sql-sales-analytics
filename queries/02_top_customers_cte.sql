-- Top 10 customers by lifetime value (CTE)
WITH customer_ltv AS (
    SELECT
        c.customer_id,
        c.name,
        c.segment,
        c.region,
        COUNT(o.order_id) AS total_orders,
        ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS lifetime_value
    FROM customers c
    JOIN orders   o ON o.customer_id = c.customer_id
    JOIN products p ON p.product_id  = o.product_id
    GROUP BY c.customer_id
)
SELECT
    customer_id,
    name,
    segment,
    region,
    total_orders,
    lifetime_value
FROM customer_ltv
ORDER BY lifetime_value DESC
LIMIT 10;
