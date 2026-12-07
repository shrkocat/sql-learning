-- Placed an order --
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- Did not place an order --
SELECT
    c.customer_id,
    c.customer_name
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- ============================================
-- LEVEL 05: SUBQUERIES AND CTEs
-- TOPIC 04: EXISTS AND NOT EXISTS
-- ============================================
-- ============================================
-- EXERCISE 1: CUSTOMERS WITH ORDERS
-- ============================================
-- Objective:
-- Find all customers who have placed at least one order.
--
-- Requirements:
-- 1. Use the customers table as your main table.
-- 2. Use EXISTS to check whether a matching order exists.
-- 3. Match customers and orders using customer_id.
--
-- Display:
-- - customer_id
-- - customer_name
-- - city
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers AS c
WHERE EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
);

-- ============================================
-- EXERCISE 2: ORDERS WITHOUT PAYMENTS
-- ============================================
-- Objective:
-- Find all orders that do not have a corresponding payment record.
--
-- Requirements:
-- 1. Use the orders table as your main table.
-- 2. Use NOT EXISTS to check for missing payment records.
-- 3. Match orders and payments using order_id.
--
-- Display:
-- - order_id
-- - customer_id
-- - total_amount
SELECT
    o.order_id,
    o.customer_id,
    o.total_amount
FROM orders AS o
WHERE NOT EXISTS (
    SELECT 1
    FROM order_payments AS p
    WHERE o.order_id = p.order_id
);


-- ============================================
-- EXERCISE 3: PRODUCTS MORE EXPENSIVE THAN
-- OTHER PRODUCTS FROM THE SAME SUPPLIER
-- ============================================
-- Objective:
-- Find products whose price is higher than at least one
-- other product from the same supplier.
--
-- Requirements:
-- 1. Use EXISTS.
-- 2. Use table aliases.
-- 3. Match products using supplier.
-- 4. Compare the prices of the two products.
-- 5. Ensure the comparison is against another product,
--    not the same product.
--
-- Display:
-- - product_name
-- - supplier
-- - price
SELECT
    p.product_name,
    p.supplier,
    p.price
FROM products AS p
WHERE EXISTS (
    SELECT 1
    FROM products AS prod
    WHERE p.supplier = prod.supplier
          AND p.price > prod.price
);
