-- Sales rep ranking by revenue, partitioned by region
SELECT
    sr.region,
    sr.name                                                   AS rep_name,
    COUNT(o.order_id)                                         AS deals_closed,
    ROUND(SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)), 2) AS total_revenue,
    RANK() OVER (
        PARTITION BY sr.region
        ORDER BY SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)) DESC
    ) AS region_rank
FROM sales_reps sr
JOIN orders   o ON o.rep_id     = sr.rep_id
JOIN products p ON p.product_id = o.product_id
GROUP BY sr.rep_id
ORDER BY sr.region, region_rank;
