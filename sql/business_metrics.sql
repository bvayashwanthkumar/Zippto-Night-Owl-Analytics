
-- ============================================================
-- ZIPPTO NIGHT OWL ANALYTICS
-- Business Metrics SQL
-- Database: DuckDB
-- Analysis period: 28 September 2026 onwards
-- Night period: 00:00 to 03:59 IST
-- ============================================================

-- Q1. Total cleaned delivered orders
SELECT COUNT(*) AS total_delivered_orders
FROM orders;


-- Q2. Net GMV by city since launch
WITH city_gmv AS (
    SELECT city, SUM(gmv) AS gross_gmv
    FROM orders
    WHERE since_launch = TRUE
    GROUP BY city
),
city_refunds AS (
    SELECT
        city_original AS city,
        SUM(refunded_gmv) AS refunded_gmv
    FROM refunds
    WHERE since_launch_original = TRUE
    GROUP BY city_original
)
SELECT
    o.city,
    ROUND(o.gross_gmv, 2) AS gross_gmv,
    ROUND(COALESCE(r.refunded_gmv, 0), 2) AS refunded_gmv,
    ROUND(o.gross_gmv - COALESCE(r.refunded_gmv, 0), 2) AS net_gmv
FROM city_gmv o
LEFT JOIN city_refunds r ON o.city = r.city
ORDER BY net_gmv DESC;


-- Q3. Night order share since launch
SELECT
    COUNT(*) FILTER (WHERE order_period = 'Night') AS night_orders,
    COUNT(*) AS total_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE order_period = 'Night')
        / COUNT(*), 2
    ) AS night_order_percentage
FROM orders
WHERE since_launch = TRUE;


-- Q4. Average order value: Night vs Day
SELECT
    order_period,
    COUNT(*) AS total_orders,
    ROUND(AVG(gmv), 2) AS average_order_value
FROM orders
WHERE since_launch = TRUE
GROUP BY order_period
ORDER BY order_period;


-- Q5. On-time delivery percentage: Night vs Day
SELECT
    order_period,
    COUNT(*) AS total_orders,
    COUNT(*) FILTER (
        WHERE delivered_minutes <= promised_minutes
    ) AS on_time_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (
            WHERE delivered_minutes <= promised_minutes
        ) / COUNT(*), 2
    ) AS on_time_percentage
FROM orders
WHERE since_launch = TRUE
GROUP BY order_period
ORDER BY order_period;


-- Q6. Contribution margin per order: Night vs Day
-- Net revenue = 22% of (GMV - discount) + delivery fee
-- Packaging cost = Rs. 7 per order
-- Night store cost = Rs. 2,300 per enabled store per night
-- Fixed costs include zero-order store-nights.

WITH order_economics AS (
    SELECT
        o.order_period,
        (
            0.22 * (o.gmv - o.discount)
            + o.delivery_fee
            - r.rider_cost_per_order
            - 7.0
        ) AS contribution_before_store_cost
    FROM orders o
    JOIN rider_cost r ON o.order_hour = r.hour
    WHERE o.since_launch = TRUE
),
period_summary AS (
    SELECT
        order_period,
        COUNT(*) AS total_orders,
        SUM(contribution_before_store_cost)
            AS contribution_before_store_cost
    FROM order_economics
    GROUP BY order_period
),
night_store_cost AS (
    SELECT
        COUNT(*) FILTER (WHERE night_enabled = TRUE)
        * 2300.0
        * (
            DATE_DIFF(
                'day',
                DATE '2026-09-28',
                (SELECT MAX(order_date)
                 FROM orders
                 WHERE since_launch = TRUE)
            ) + 1
        ) AS total_night_store_cost
    FROM stores
)
SELECT
    p.order_period,
    p.total_orders,
    ROUND(p.contribution_before_store_cost, 2)
        AS contribution_before_store_cost,
    ROUND(
        CASE WHEN p.order_period = 'Night'
             THEN n.total_night_store_cost ELSE 0 END,
        2
    ) AS allocated_night_store_cost,
    ROUND(
        p.contribution_before_store_cost
        - CASE WHEN p.order_period = 'Night'
               THEN n.total_night_store_cost ELSE 0 END,
        2
    ) AS total_contribution_margin,
    ROUND(
        (
            p.contribution_before_store_cost
            - CASE WHEN p.order_period = 'Night'
                   THEN n.total_night_store_cost ELSE 0 END
        ) / p.total_orders,
        2
    ) AS contribution_margin_per_order
FROM period_summary p
CROSS JOIN night_store_cost n
ORDER BY p.order_period;


-- Q7. City with the lowest contribution margin per night order
WITH city_night_economics AS (
    SELECT
        o.city,
        COUNT(*) AS night_orders,
        SUM(
            0.22 * (o.gmv - o.discount)
            + o.delivery_fee
            - r.rider_cost_per_order
            - 7.0
        ) AS contribution_before_store_cost
    FROM orders o
    JOIN rider_cost r ON o.order_hour = r.hour
    WHERE o.since_launch = TRUE
      AND o.order_period = 'Night'
    GROUP BY o.city
)
SELECT
    city,
    night_orders,
    ROUND(contribution_before_store_cost, 2)
        AS contribution_before_store_cost,
    515200.00 AS fixed_night_store_cost,
    ROUND(contribution_before_store_cost - 515200, 2)
        AS total_contribution_margin,
    ROUND(
        (contribution_before_store_cost - 515200) / night_orders,
        2
    ) AS contribution_margin_per_night_order
FROM city_night_economics
ORDER BY contribution_margin_per_night_order ASC;


-- Q8. Night customer repeat rate
WITH customer_night_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS night_orders
    FROM orders
    WHERE since_launch = TRUE
      AND order_period = 'Night'
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS customers_with_night_orders,
    COUNT(*) FILTER (WHERE night_orders >= 2)
        AS repeat_night_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE night_orders >= 2)
        / COUNT(*), 2
    ) AS night_repeat_rate_percentage
FROM customer_night_orders;


-- Q9. Refund rate: Night vs Day
WITH period_gmv AS (
    SELECT
        order_period,
        SUM(gmv) AS total_gmv
    FROM orders
    WHERE since_launch = TRUE
    GROUP BY order_period
),
period_refunds AS (
    SELECT
        order_period_original AS order_period,
        SUM(refunded_gmv) AS total_refunded_gmv
    FROM refunds
    WHERE since_launch_original = TRUE
    GROUP BY order_period_original
)
SELECT
    g.order_period,
    ROUND(g.total_gmv, 2) AS total_gmv,
    ROUND(COALESCE(r.total_refunded_gmv, 0), 2)
        AS refunded_gmv,
    ROUND(
        100.0 * COALESCE(r.total_refunded_gmv, 0)
        / NULLIF(g.total_gmv, 0), 2
    ) AS refund_rate_percentage
FROM period_gmv g
LEFT JOIN period_refunds r
    ON g.order_period = r.order_period
ORDER BY g.order_period;


-- Q10. Duplicate order rows in the raw source data
-- Raw row count minus distinct order IDs.
SELECT
    COUNT(*) AS raw_order_rows,
    COUNT(DISTINCT order_id) AS unique_order_ids,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_rows_removed
FROM read_csv_auto('data/raw/orders.csv');


-- Q11. Raw rows with UTC timestamps (legacy POS)
SELECT
    COUNT(*) AS utc_timestamp_rows
FROM read_csv_auto('data/raw/orders.csv')
WHERE source_system = 'legacy_pos';


-- Q12. Experiment: Night orders per assigned user
-- LEFT JOIN retains users who placed zero night orders.

WITH assigned_users AS (
    SELECT customer_id, experiment_group
    FROM experiment
    WHERE assigned_at >= DATE '2026-09-28'
),
night_orders AS (
    SELECT
        customer_id,
        COUNT(*) AS night_order_count
    FROM orders
    WHERE since_launch = TRUE
      AND order_period = 'Night'
    GROUP BY customer_id
),
group_metrics AS (
    SELECT
        a.experiment_group,
        COUNT(DISTINCT a.customer_id) AS assigned_users,
        SUM(COALESCE(n.night_order_count, 0)) AS total_night_orders,
        AVG(COALESCE(n.night_order_count, 0)) AS orders_per_user
    FROM assigned_users a
    LEFT JOIN night_orders n
        ON a.customer_id = n.customer_id
    GROUP BY a.experiment_group
)
SELECT
    experiment_group,
    assigned_users,
    total_night_orders,
    ROUND(orders_per_user, 4) AS night_orders_per_user,
    ROUND(
        100.0 * (
            MAX(CASE WHEN experiment_group = 'free_delivery'
                     THEN orders_per_user END) OVER ()
            -
            MAX(CASE WHEN experiment_group = 'control'
                     THEN orders_per_user END) OVER ()
        )
        / NULLIF(
            MAX(CASE WHEN experiment_group = 'control'
                     THEN orders_per_user END) OVER (),
            0
        ), 2
    ) AS experiment_lift_percentage
FROM group_metrics
ORDER BY experiment_group;
