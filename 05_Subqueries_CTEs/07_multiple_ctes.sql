WITH customer_spending AS (
    SELECT
        customer_id,
        SUM(total_amount) AS total_spending
    FROM orders
    GROUP BY customer_id
),
customer_order_count AS (
    SELECT
        customer_id,
        COUNT(order_id) AS total_orders
    FROM orders
    GROUP BY customer_id
)
SELECT
    c.customer_name,
    cs.total_spending,
    coc.total_orders
FROM customers AS c
INNER JOIN customer_spending AS cs
    ON c.customer_id = cs.customer_id
INNER JOIN customer_order_count AS coc
    ON c.customer_id = coc.customer_id;

-- ============================================
-- LEVEL 05: SUBQUERIES AND CTEs
-- TOPIC 07: MULTIPLE CTEs
-- ============================================

-- ============================================
-- EXERCISE 1: CUSTOMER PERFORMANCE REPORT
-- ============================================
-- Objective:
-- Create a report showing each customer's total spending
-- and number of orders.
--
-- Requirements:
-- 1. Create a CTE named customer_spending.
--    - Calculate SUM(total_amount) per customer.
--
-- 2. Create a second CTE named customer_order_count.
--    - Calculate COUNT(order_id) per customer.
--
-- 3. Use the customers table in your final query.
-- 4. Join both CTEs to the customers table using customer_id.
-- 5. Use LEFT JOINs so all customers are retained,
--    including those without orders.
-- 6. Use COALESCE to display 0 for missing spending
--    and order counts.
--
-- Display:
-- - customer_name
-- - total_spending
-- - total_orders
--
-- Sort by total_spending in descending order.
WITH customer_spending AS (
    SELECT
        o.customer_id,
        SUM(o.total_amount) AS total_spending
    FROM orders AS o
    GROUP BY o.customer_id
),
customer_order_count AS (
    SELECT
        od.customer_id,
        COUNT(od.order_id) AS total_orders
    FROM orders AS od
    GROUP BY od.customer_id
)
SELECT
    c.customer_name,
    COALESCE(cs.total_spending, 0) AS total_spending,
    COALESCE(coc.total_orders, 0) AS total_orders
FROM customers as c
LEFT JOIN customer_spending as cs
    ON c.customer_id = cs.customer_id
LEFT JOIN customer_order_count as coc
    ON c.customer_id = coc.customer_id
ORDER BY cs.total_spending DESC;

SELECT * FROM orders;