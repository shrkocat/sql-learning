WITH supplier_summary AS (
    SELECT
        supplier,
        AVG(price) AS average_price
    FROM products
    GROUP BY supplier
)
SELECT
    supplier,
    average_price
FROM supplier_summary;

WITH supplier_inventory AS (
    SELECT
        supplier,
        AVG(stock_quantity) AS average_stock
    FROM products
    GROUP BY supplier
)
SELECT
    supplier,
    ROUND(average_stock, 2) AS average_stock
FROM supplier_inventory
WHERE supplier IS NOT NULL
  AND average_stock > 15
ORDER BY average_stock DESC;


-- ============================================
-- LEVEL 05: SUBQUERIES AND CTEs
-- TOPIC 06: COMMON TABLE EXPRESSIONS (CTEs)
-- ============================================

-- ============================================
-- EXERCISE 1: PRODUCT CATEGORY SUMMARY
-- ============================================
-- Objective:
-- Create a summary of products grouped by category,
-- then identify categories with an average price
-- greater than 5,000.
--
-- Requirements:
-- 1. Create a CTE named category_summary.
-- 2. Calculate the average product price per category.
-- 3. Calculate the total number of products per category.
-- 4. Use the main query to filter categories whose
--    average price is greater than 5,000.
-- 5. Sort by average price in descending order.
--
-- Display:
-- - category
-- - average_price
-- - total_products
WITH category_summary AS (
    SELECT
        category,
        ROUND(AVG(price), 2) AS average_price,
        COUNT(*) AS total_number
    FROM products
    GROUP BY category
)
SELECT
    category,
    average_price,
    total_number
FROM category_summary
WHERE average_price > 5000
ORDER BY average_price DESC;

-- ============================================
-- EXERCISE 2: SUPPLIER INVENTORY SUMMARY
-- ============================================
-- Objective:
-- Summarize the total stock quantity for each supplier,
-- then display suppliers with total stock greater than 30.
--
-- Requirements:
-- 1. Create a CTE named supplier_inventory.
-- 2. Calculate SUM(stock_quantity) per supplier.
-- 3. Use the main query to filter total stock greater than 30.
--
-- Display:
-- - supplier
-- - total_stock
--
-- Sort by total_stock in descending order.
WITH supplier_inventory AS (
    SELECT
        supplier,
        SUM(stock_quantity) AS total_stock
    FROM products
    GROUP BY supplier
)
SELECT
    supplier,
    total_stock
FROM supplier_inventory
WHERE total_stock > 30
ORDER BY total_stock DESC;

-- ============================================
-- EXERCISE 3: CUSTOMER ORDER SUMMARY
-- ============================================
-- Objective:
-- Calculate the total amount spent by each customer,
-- then identify customers whose total spending
-- exceeds 3,000.
--
-- Requirements:
-- 1. Create a CTE named customer_spending.
-- 2. Use customers and orders tables.
-- 3. Calculate SUM(total_amount) per customer.
-- 4. Use the main query to filter total spending
--    greater than 3,000.
--
-- Display:
-- - customer_name
-- - total_spending
--
-- Sort by total_spending in descending order.
WITH customer_spending AS (
    SELECT
        c.customer_name,
        SUM(o.total_amount) AS total_spending
    FROM customers AS c

    -- Inner Join to avoid null --
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_name
)
SELECT
    customer_name,
    total_spending
FROM customer_spending
WHERE total_spending > 3000
ORDER BY total_spending DESC;

SELECT * FROM customers;
SELECT * FROM orders;