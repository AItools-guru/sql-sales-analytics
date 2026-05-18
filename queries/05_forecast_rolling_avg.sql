-- 3-month rolling average revenue forecast
WITH monthly_revenue AS (
    SELECT
        STRFTIME('%Y-%m', o.order_date) AS month,
        ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS revenue
    FROM orders o
    JOIN products p ON p.product_id = o.product_id
    GROUP BY STRFTIME('%Y-%m', o.order_date)
)
SELECT
    month,
    revenue,
    ROUND(AVG(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ), 2) AS rolling_3m_avg
FROM monthly_revenue
ORDER BY month;
