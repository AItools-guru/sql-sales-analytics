# Sample Query Output

Results from running `python3 run_queries.py` against 500 orders, 50 customers, 20 products, and 8 sales reps.

---

## 01 — Revenue by Region

| region | total_orders | total_revenue |
|--------|-------------|---------------|
| North  | 131         | 619,022.50    |
| South  | 129         | 574,352.50    |
| West   | 118         | 561,497.50    |
| East   | 122         | 519,250.00    |

## 02 — Top Customers by LTV (CTE)

| customer_id | name              | segment    | region | total_orders | lifetime_value |
|-------------|-------------------|------------|--------|-------------|----------------|
| 48          | Vibe Technologies | Enterprise | West   | 15          | 78,800.00      |
| 50          | Zeal Innovations  | Enterprise | South  | 16          | 74,115.00      |
| 21          | Unity Software    | Enterprise | North  | 13          | 67,465.00      |
| 22          | Vertex Solutions  | Enterprise | South  | 14          | 67,420.00      |
| 14          | Nexus Global      | Startup    | South  | 13          | 63,610.00      |

## 03 — Monthly Cohort Retention

| cohort_month | months_since_first | active_customers |
|--------------|-------------------|------------------|
| 2024-01      | 0                 | 4                |
| 2024-01      | 1                 | 2                |
| 2024-01      | 2                 | 4                |
| 2024-01      | 3                 | 1                |
| 2024-01      | 4                 | 2                |

## 04 — Sales Rep Ranking (Window Functions)

| region | rep_name        | deals_closed | total_revenue | region_rank |
|--------|-----------------|-------------|---------------|-------------|
| East   | Elena Petrova   | 64          | 280,650.00    | 1           |
| East   | Frank Osei      | 58          | 238,600.00    | 2           |
| North  | Alice Martin    | 73          | 358,817.50    | 1           |
| North  | Bob Chen        | 58          | 260,205.00    | 2           |
| South  | Carla Rodriguez | 66          | 293,960.00    | 1           |

## 05 — 3-Month Rolling Average Revenue

| month   | revenue    | rolling_3m_avg |
|---------|-----------|----------------|
| 2024-01 | 88,950.00 | 88,950.00      |
| 2024-02 | 80,597.50 | 84,773.75      |
| 2024-03 | 94,577.50 | 88,041.67      |
| 2024-04 | 99,180.00 | 91,451.67      |
| 2024-05 | 98,820.00 | 97,525.83      |

## 06 — Product Category Revenue Mix

| category | category_revenue | pct_share |
|----------|-----------------|-----------|
| Software | 938,032.50      | 41.25%    |
| Hardware | 747,800.00      | 32.88%    |
| Services | 588,290.00      | 25.87%    |

## 07 — Order Frequency Segments

| frequency_segment | customer_count | avg_spend  |
|-------------------|---------------|------------|
| Loyal             | 49            | 46,272.91  |
| Returning         | 1             | 6,750.00   |

## 08 — YoY Growth by Region

| region | revenue_2024 | revenue_2025 | growth_pct |
|--------|-------------|-------------|------------|
| South  | 271,482.50  | 302,870.00  | +11.56%    |
| West   | 265,402.50  | 296,095.00  | +11.56%    |
| North  | 298,585.00  | 320,437.50  | +7.32%     |
| East   | 307,452.50  | 211,797.50  | -31.11%    |

## 09 — Average Order Value Trend

| month   | order_count | avg_order_value | moving_avg_3m |
|---------|------------|-----------------|---------------|
| 2024-01 | 18         | 4,941.67        | 4,941.67      |
| 2024-02 | 20         | 4,029.88        | 4,485.77      |
| 2024-03 | 20         | 4,728.88        | 4,566.81      |
| 2024-04 | 21         | 4,722.86        | 4,493.87      |
| 2024-05 | 23         | 4,296.52        | 4,582.75      |

## 10 — Churn Risk Score

| customer_id | name               | segment    | region | last_order_date | days_since_last | churn_status |
|-------------|-------------------|------------|--------|----------------|-----------------|--------------|
| 18          | Ridge Technologies | SMB        | South  | 2025-03-20     | 286             | Churned      |
| 7           | Granite LLC        | SMB        | East   | 2025-03-25     | 281             | Churned      |
| 4           | Delta Tech         | Enterprise | West   | 2025-06-05     | 209             | Churned      |
| 26          | Zenith Corp        | SMB        | South  | 2025-06-08     | 206             | Churned      |
| 11          | Keystone Digital   | Enterprise | East   | 2025-06-28     | 186             | Churned      |
