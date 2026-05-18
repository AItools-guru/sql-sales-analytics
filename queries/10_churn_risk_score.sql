-- Churn risk scoring based on recency
WITH last_orders AS (
    SELECT
        c.customer_id,
        c.name,
        c.segment,
        c.region,
        MAX(o.order_date) AS last_order_date,
        CAST(JULIANDAY('2025-12-31') - JULIANDAY(MAX(o.order_date)) AS INTEGER) AS days_since_last
    FROM customers c
    JOIN orders o ON o.customer_id = c.customer_id
    GROUP BY c.customer_id
)
SELECT
    customer_id,
    name,
    segment,
    region,
    last_order_date,
    days_since_last,
    CASE
        WHEN days_since_last < 90  THEN 'Active'
        WHEN days_since_last <= 180 THEN 'At Risk'
        ELSE 'Churned'
    END AS churn_status
FROM last_orders
ORDER BY days_since_last DESC;
