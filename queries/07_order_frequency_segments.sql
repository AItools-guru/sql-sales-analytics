-- Customer segmentation by order frequency
SELECT
    CASE
        WHEN order_count = 1  THEN 'One-time'
        WHEN order_count <= 5 THEN 'Returning'
        ELSE 'Loyal'
    END AS frequency_segment,
    COUNT(*)        AS customer_count,
    ROUND(AVG(total_spend), 2) AS avg_spend
FROM (
    SELECT
        o.customer_id,
        COUNT(o.order_id) AS order_count,
        SUM(o.quantity * p.unit_price * (1 - o.discount_pct / 100.0)) AS total_spend
    FROM orders o
    JOIN products p ON p.product_id = o.product_id
    GROUP BY o.customer_id
)
GROUP BY frequency_segment
ORDER BY customer_count DESC;
