-- Monthly cohort retention analysis
WITH cohorts AS (
    SELECT
        customer_id,
        STRFTIME('%Y-%m', first_purchase_date) AS cohort_month
    FROM customers
),
order_months AS (
    SELECT
        o.customer_id,
        STRFTIME('%Y-%m', o.order_date) AS order_month
    FROM orders o
),
retention AS (
    SELECT
        c.cohort_month,
        om.order_month,
        CAST(
            (JULIANDAY(om.order_month || '-01') - JULIANDAY(c.cohort_month || '-01')) / 30
        AS INTEGER) AS months_since_first,
        COUNT(DISTINCT om.customer_id) AS active_customers
    FROM cohorts c
    JOIN order_months om ON om.customer_id = c.customer_id
    GROUP BY c.cohort_month, om.order_month
)
SELECT
    cohort_month,
    months_since_first,
    active_customers
FROM retention
WHERE months_since_first >= 0
ORDER BY cohort_month, months_since_first;
