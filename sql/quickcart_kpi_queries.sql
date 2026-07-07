-- QuickCart Intelligence KPI Queries
-- Assumption: completed revenue is calculated from non-cancelled orders.

-- 1. Total orders, revenue, and average order value
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    AVG(CASE WHEN order_status <> 'Cancelled' THEN order_value END) AS average_order_value
FROM quick_commerce_orders;

-- 2. Revenue by company
SELECT
    company,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    AVG(CASE WHEN order_status <> 'Cancelled' THEN order_value END) AS average_order_value
FROM quick_commerce_orders
GROUP BY company
ORDER BY total_revenue DESC;

-- 3. Revenue by city
SELECT
    city,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    AVG(CASE WHEN order_status <> 'Cancelled' THEN order_value END) AS average_order_value
FROM quick_commerce_orders
GROUP BY city
ORDER BY total_revenue DESC;

-- 4. Daily revenue trend
SELECT
    order_date,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS daily_revenue
FROM quick_commerce_orders
GROUP BY order_date
ORDER BY order_date;

-- 5. Average delivery time by company
SELECT
    company,
    AVG(delivery_time_min) AS avg_delivery_time_min,
    AVG(promised_delivery_time_min) AS avg_promised_delivery_time_min,
    AVG(delivery_time_min - promised_delivery_time_min) AS avg_delivery_delay_min
FROM quick_commerce_orders
WHERE order_status <> 'Cancelled'
GROUP BY company
ORDER BY avg_delivery_time_min;

-- 6. Late delivery percentage
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN delivery_time_min > promised_delivery_time_min THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_percentage
FROM quick_commerce_orders
WHERE order_status <> 'Cancelled';

-- 7. City ranking by revenue
SELECT
    city,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) DESC
    ) AS revenue_rank
FROM quick_commerce_orders
GROUP BY city
ORDER BY revenue_rank;

-- 8. Top categories by revenue
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    AVG(CASE WHEN order_status <> 'Cancelled' THEN order_value END) AS average_order_value
FROM quick_commerce_orders
GROUP BY category
ORDER BY total_revenue DESC;

-- 9. Rating vs delivery delay
SELECT
    CASE
        WHEN delivery_time_min <= promised_delivery_time_min THEN 'On time or early'
        WHEN delivery_time_min - promised_delivery_time_min BETWEEN 1 AND 5 THEN '1-5 min late'
        WHEN delivery_time_min - promised_delivery_time_min BETWEEN 6 AND 10 THEN '6-10 min late'
        ELSE 'More than 10 min late'
    END AS delivery_delay_group,
    COUNT(*) AS total_orders,
    AVG(customer_rating) AS avg_customer_rating,
    AVG(delivery_time_min - promised_delivery_time_min) AS avg_delay_min
FROM quick_commerce_orders
WHERE order_status <> 'Cancelled'
  AND customer_rating IS NOT NULL
GROUP BY
    CASE
        WHEN delivery_time_min <= promised_delivery_time_min THEN 'On time or early'
        WHEN delivery_time_min - promised_delivery_time_min BETWEEN 1 AND 5 THEN '1-5 min late'
        WHEN delivery_time_min - promised_delivery_time_min BETWEEN 6 AND 10 THEN '6-10 min late'
        ELSE 'More than 10 min late'
    END
ORDER BY avg_delay_min;

-- 10. Discount impact
SELECT
    CASE
        WHEN discount_amount IS NULL OR discount_amount = 0 THEN 'No discount'
        WHEN discount_amount BETWEEN 1 AND 25 THEN 'Low discount'
        WHEN discount_amount BETWEEN 26 AND 75 THEN 'Medium discount'
        ELSE 'High discount'
    END AS discount_group,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue,
    AVG(CASE WHEN order_status <> 'Cancelled' THEN order_value END) AS average_order_value,
    AVG(discount_amount) AS avg_discount_amount
FROM quick_commerce_orders
GROUP BY
    CASE
        WHEN discount_amount IS NULL OR discount_amount = 0 THEN 'No discount'
        WHEN discount_amount BETWEEN 1 AND 25 THEN 'Low discount'
        WHEN discount_amount BETWEEN 26 AND 75 THEN 'Medium discount'
        ELSE 'High discount'
    END
ORDER BY average_order_value DESC;

-- 11. Cancelled order percentage
SELECT
    COUNT(*) AS total_orders,
    SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END) AS cancelled_orders,
    ROUND(
        100.0 * SUM(CASE WHEN order_status = 'Cancelled' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS cancelled_order_percentage
FROM quick_commerce_orders;

-- 12. Window function ranking for top cities by company
WITH city_company_revenue AS (
    SELECT
        company,
        city,
        SUM(CASE WHEN order_status <> 'Cancelled' THEN order_value ELSE 0 END) AS total_revenue
    FROM quick_commerce_orders
    GROUP BY company, city
)
SELECT
    company,
    city,
    total_revenue,
    DENSE_RANK() OVER (
        PARTITION BY company
        ORDER BY total_revenue DESC
    ) AS city_rank_within_company
FROM city_company_revenue
ORDER BY company, city_rank_within_company;

-- 13. CTE for delivery SLA analysis
WITH delivery_sla AS (
    SELECT
        order_id,
        company,
        city,
        delivery_time_min,
        promised_delivery_time_min,
        delivery_time_min - promised_delivery_time_min AS delivery_delay_min,
        CASE
            WHEN delivery_time_min <= promised_delivery_time_min THEN 'Met SLA'
            ELSE 'Missed SLA'
        END AS sla_status
    FROM quick_commerce_orders
    WHERE order_status <> 'Cancelled'
)
SELECT
    company,
    city,
    COUNT(*) AS completed_orders,
    SUM(CASE WHEN sla_status = 'Missed SLA' THEN 1 ELSE 0 END) AS late_orders,
    ROUND(
        100.0 * SUM(CASE WHEN sla_status = 'Missed SLA' THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS late_order_percentage,
    AVG(delivery_delay_min) AS avg_delivery_delay_min
FROM delivery_sla
GROUP BY company, city
ORDER BY late_order_percentage DESC, avg_delivery_delay_min DESC;

-- 14. Distance impact on delivery performance
SELECT
    CASE
        WHEN distance_km < 1 THEN 'Under 1 km'
        WHEN distance_km BETWEEN 1 AND 3 THEN '1-3 km'
        WHEN distance_km BETWEEN 3.01 AND 5 THEN '3-5 km'
        ELSE 'Above 5 km'
    END AS distance_band,
    COUNT(*) AS total_orders,
    AVG(delivery_time_min) AS avg_delivery_time_min,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_time_min > promised_delivery_time_min THEN 1 ELSE 0 END)
        / NULLIF(COUNT(*), 0),
        2
    ) AS late_delivery_percentage,
    AVG(customer_rating) AS avg_customer_rating
FROM quick_commerce_orders
WHERE order_status <> 'Cancelled'
GROUP BY
    CASE
        WHEN distance_km < 1 THEN 'Under 1 km'
        WHEN distance_km BETWEEN 1 AND 3 THEN '1-3 km'
        WHEN distance_km BETWEEN 3.01 AND 5 THEN '3-5 km'
        ELSE 'Above 5 km'
    END
ORDER BY avg_delivery_time_min;
