-- Year-over-year revenue growth by region (2024 vs 2025)
WITH yearly AS (
    SELECT
        c.region,
        STRFTIME('%Y', o.order_date) AS year,
        ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS revenue
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    JOIN products  p ON p.product_id  = o.product_id
    GROUP BY c.region, STRFTIME('%Y', o.order_date)
)
SELECT
    y24.region,
    y24.revenue AS revenue_2024,
    y25.revenue AS revenue_2025,
    ROUND((y25.revenue - y24.revenue) * 100.0 / y24.revenue, 2) AS growth_pct
FROM yearly y24
JOIN yearly y25 ON y25.region = y24.region AND y25.year = '2025'
WHERE y24.year = '2024'
ORDER BY growth_pct DESC;
