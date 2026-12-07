WITH customer_sales AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.total_amount) AS total_spending,
        COUNT(o.order_id) AS total_orders
    FROM customers AS c
    LEFT JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY
        c.customer_id,
        c.customer_name
)
SELECT
    customer_name,
    total_spending,
    total_orders
FROM customer_sales
ORDER BY total_spending DESC NULLS LAST;


-- ============================================
-- LEVEL 05: SUBQUERIES AND CTEs
-- TOPIC 08: CTEs WITH JOINS AND AGGREGATIONS
-- ============================================

-- ============================================
-- EXERCISE 1: CUSTOMER ORDER REPORT
-- ============================================
-- Objective:
-- Create a report showing each customer's total
-- spending and number of orders.
--
-- Requirements:
-- 1. Create a CTE named customer_order_summary.
-- 2. JOIN customers and orders inside the CTE.
-- 3. Use LEFT JOIN to retain all customers.
-- 4. Calculate SUM(total_amount).
-- 5. Calculate COUNT(order_id).
-- 6. GROUP BY each customer.
-- 7. Use COALESCE in the outer query to display
--    zero for customers without orders.
--
-- Display:
-- - customer_name
-- - total_spending
-- - total_orders
--
-- Sort by total_spending in descending order.
WITH customer_order_summary AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.total_amount) AS total_spending,
        COUNT(o.order_id) AS total_orders
    FROM customers AS c
    LEFT JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT
    customer_name,
    COALESCE(total_spending, 0) AS total_spending,
    COALESCE(total_orders, 0) AS total_orders
FROM customer_order_summary
ORDER BY total_spending DESC NULLS LAST;