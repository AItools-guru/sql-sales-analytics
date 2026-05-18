-- Total revenue by region
SELECT
    c.region,
    COUNT(o.order_id)                                        AS total_orders,
    ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS total_revenue
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN products  p ON p.product_id  = o.product_id
GROUP BY c.region
ORDER BY total_revenue DESC;
