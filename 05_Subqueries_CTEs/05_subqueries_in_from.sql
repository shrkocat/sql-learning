SELECT
    supplier,
    average_price
FROM (
    SELECT
        supplier,
        ROUND(AVG(price),2) AS average_price
    FROM products
    GROUP BY supplier
) AS supplier_summary
WHERE average_price > 5000;



-- ============================================
-- LEVEL 05: SUBQUERIES AND CTEs
-- TOPIC 05: SUBQUERIES IN FROM
-- ============================================

-- ============================================
-- EXERCISE 1: SUPPLIER INVENTORY SUMMARY
-- ============================================
-- Objective:
-- Generate an inventory summary for each supplier,
-- then identify suppliers with an average stock
-- quantity greater than 15.
--
-- Requirements:
-- 1. Use a subquery inside the FROM clause.
-- 2. Calculate the average stock_quantity per supplier
--    in the inner query.
-- 3. Give the derived table an alias.
-- 4. Filter the average stock quantity in the outer query.
--
-- Display:
-- - supplier
-- - average_stock
--
-- Sort the results by average_stock in descending order.
--
-- WRITE YOUR QUERY BELOW:
SELECT
    COALESCE(NULLIF(supplier, ''), NULL),
    average_stock
FROM (
    SELECT
        supplier,
        ROUND(AVG(stock_quantity), 0) AS average_stock
    FROM products
    GROUP BY supplier
) AS supplier_inventory
WHERE supplier IS NOT NULL
ORDER BY average_stock DESC;


SELECT * FROM products;