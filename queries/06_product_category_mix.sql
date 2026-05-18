-- Revenue percentage share per product category
SELECT
    p.category,
    ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS category_revenue,
    ROUND(
        SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)) * 100.0 /
        SUM(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0))) OVER (),
    2) AS pct_share
FROM orders o
JOIN products p ON p.product_id = o.product_id
GROUP BY p.category
ORDER BY pct_share DESC;
