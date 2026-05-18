-- Monthly average order value + 3-month moving average
WITH monthly_aov AS (
    SELECT
        STRFTIME('%Y-%m', o.order_date) AS month,
        COUNT(o.order_id) AS order_count,
        ROUND(
            SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)) / COUNT(o.order_id),
        2) AS avg_order_value
    FROM orders o
    JOIN products p ON p.product_id = o.product_id
    GROUP BY STRFTIME('%Y-%m', o.order_date)
)
SELECT
    month,
    order_count,
    avg_order_value,
    ROUND(AVG(avg_order_value) OVER (
        ORDER BY month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS moving_avg_3m
FROM monthly_aov
ORDER BY month;
