
-- ============================================================
-- LEVEL 5: SUBQUERIES AND CTEs
-- Topic 9: Practice Exercises
-- ============================================================

-- ============================================================
-- EXERCISE 1: Products Above Average Price
-- CONCEPT: Scalar Subquery
-- ============================================================

-- BUSINESS SCENARIO:
-- The product management team wants to identify products
-- that are priced higher than the overall average product price.
--
-- TASKS:
-- 1. Display the product name, category, and price.
-- 2. Calculate the average price of all products using a subquery.
-- 3. Return only products with a price greater than the average.
-- 4. Sort the results by price in descending order.
--
-- STEP-BY-STEP APPROACH:
-- 1. Start with the products table.
-- 2. Use a subquery to calculate AVG(price).
-- 3. Place the subquery inside the WHERE condition.
-- 4. Compare each product's price against the calculated average.
-- 5. Sort the final results from highest to lowest price.

SELECT
    product_name,
    category,
    price
FROM products
WHERE price > (
    SELECT AVG(price)
    FROM products
)
ORDER BY price DESC;


-- ============================================================
-- EXERCISE 2: Customers Without Orders
-- CONCEPT: Correlated Subquery + NOT EXISTS
-- ============================================================

-- BUSINESS SCENARIO:
-- The sales team wants to identify customers who have never
-- placed an order so they can follow up with those customers.
--
-- TASKS:
-- 1. Display customer ID, customer name, and city.
-- 2. Identify customers who have no matching records in orders.
-- 3. Use NOT EXISTS to check for missing orders.
-- 4. Sort the results alphabetically by customer name.
--
-- STEP-BY-STEP APPROACH:
-- 1. Start with the customers table and assign alias c.
-- 2. Use NOT EXISTS in the WHERE clause.
-- 3. Inside the subquery, retrieve records from orders.
-- 4. Match orders.customer_id with customers.customer_id.
-- 5. NOT EXISTS keeps only customers with no matching order.
-- 6. Sort the final result by customer name.

SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers AS c
WHERE NOT EXISTS (
    SELECT 1
    FROM orders AS o
    WHERE o.customer_id = c.customer_id
)
ORDER BY c.customer_name;


-- ============================================================
-- EXERCISE 3: Customers Spending Above Average
-- CONCEPT: Multiple CTEs + Aggregation + CROSS JOIN
-- ============================================================

-- BUSINESS SCENARIO:
-- Management wants to identify customers whose total spending
-- is higher than the average spending per customer.
--
-- TASKS:
-- 1. Create a CTE named customer_spending.
-- 2. Join customers and orders using customer_id.
-- 3. Calculate each customer's total spending using SUM().
-- 4. Group the results by customer ID and customer name.
-- 5. Create another CTE named average_spending.
-- 6. Calculate the average of the customer spending totals.
-- 7. Compare each customer's spending against that average.
-- 8. Display customer ID, name, and total spending.
-- 9. Sort the results by total spending in descending order.
--
-- STEP-BY-STEP APPROACH:
-- 1. Start with a WITH clause.
-- 2. Build customer_spending by joining customers and orders.
-- 3. Use SUM(total_amount) to calculate customer spending.
-- 4. Group by customer ID and customer name.
-- 5. Add a second CTE called average_spending.
-- 6. Calculate AVG(total_spending) from customer_spending.
-- 7. Select from customer_spending in the final query.
-- 8. CROSS JOIN average_spending to make the average value
--    available to every customer row.
-- 9. Filter customers whose spending exceeds the average.
-- 10. Sort the results from highest to lowest spending.

WITH customer_spending AS (
    SELECT
        c.customer_id,
        c.customer_name,
        SUM(o.total_amount) AS total_spending
    FROM customers AS c
    INNER JOIN orders AS o
        ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.customer_name
),
average_spending AS (
    SELECT
        AVG(total_spending) AS average_spending
    FROM customer_spending
)
SELECT
    cs.customer_id,
    cs.customer_name,
    cs.total_spending
FROM customer_spending AS cs
CROSS JOIN average_spending AS av
WHERE cs.total_spending > av.average_spending
ORDER BY cs.total_spending DESC;