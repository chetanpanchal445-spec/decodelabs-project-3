/*
=========================================================
PROJECT: E-COMMERCE SQL DATA ANALYSIS
DATABASE: PostgreSQL
TABLE: ecommerce_orders

OBJECTIVE:
Analyze e-commerce orders and extract useful
business insights using SQL.

AUTHOR: Data Analyst Portfolio Project
=========================================================
*/


-- =====================================================
-- 1. DATA EXPLORATION
-- Purpose: Understand the dataset structure and records.
-- =====================================================

-- Display all records
SELECT *
FROM ecommerce_orders;


-- Display selected important columns
SELECT
    orderid,
    date,
    customerid,
    product,
    quantity,
    unitprice,
    totalprice
FROM ecommerce_orders;


-- Total number of orders
SELECT COUNT(*) AS total_orders
FROM ecommerce_orders;


-- Find unique customers
SELECT COUNT(DISTINCT customerid) AS unique_customers
FROM ecommerce_orders;


-- Find available products
SELECT DISTINCT product
FROM ecommerce_orders;


-- Find available order statuses
SELECT DISTINCT orderstatus
FROM ecommerce_orders;


-- =====================================================
-- 2. DATA FILTERING
-- Purpose: Retrieve records based on conditions.
-- =====================================================

-- Find Laptop orders
SELECT *
FROM ecommerce_orders
WHERE product = 'Laptop';


-- Find orders above 1000
SELECT *
FROM ecommerce_orders
WHERE totalprice > 1000;


-- Find delivered orders
SELECT *
FROM ecommerce_orders
WHERE orderstatus = 'Delivered';


-- Find cancelled orders
SELECT *
FROM ecommerce_orders
WHERE orderstatus = 'Cancelled';


-- Find Credit Card payments
SELECT *
FROM ecommerce_orders
WHERE paymentmethod = 'Credit Card';


-- Find orders placed in 2024
SELECT *
FROM ecommerce_orders
WHERE date BETWEEN '2024-01-01' AND '2024-12-31';


-- Find orders with quantity greater than 3
SELECT *
FROM ecommerce_orders
WHERE quantity > 3;


-- Find missing coupon codes
SELECT *
FROM ecommerce_orders
WHERE couponcode IS NULL;


-- Use AND condition
SELECT *
FROM ecommerce_orders
WHERE product = 'Laptop'
AND orderstatus = 'Delivered';


-- Use OR condition
SELECT *
FROM ecommerce_orders
WHERE product = 'Laptop'
OR product = 'Phone';


-- Use IN operator
SELECT *
FROM ecommerce_orders
WHERE product IN ('Laptop', 'Phone', 'Tablet');


-- =====================================================
-- 3. DATA SORTING
-- Purpose: Arrange records in ascending or descending order.
-- =====================================================

-- Highest order values
SELECT *
FROM ecommerce_orders
ORDER BY totalprice DESC;


-- Top 10 expensive orders
SELECT *
FROM ecommerce_orders
ORDER BY totalprice DESC
LIMIT 10;


-- Latest 10 orders
SELECT *
FROM ecommerce_orders
ORDER BY date DESC
LIMIT 10;


-- =====================================================
-- 4. AGGREGATION ANALYSIS
-- Purpose: Calculate important business metrics.
-- =====================================================

-- Total order value
SELECT SUM(totalprice) AS total_order_value
FROM ecommerce_orders;


-- Average order value
SELECT ROUND(AVG(totalprice), 2) AS average_order_value
FROM ecommerce_orders;


-- Highest order value
SELECT MAX(totalprice) AS highest_order_value
FROM ecommerce_orders;


-- Lowest order value
SELECT MIN(totalprice) AS lowest_order_value
FROM ecommerce_orders;


-- Total quantity ordered
SELECT SUM(quantity) AS total_quantity
FROM ecommerce_orders;


-- All major metrics together
SELECT
    COUNT(*) AS total_orders,
    COUNT(DISTINCT customerid) AS unique_customers,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(totalprice), 2) AS total_order_value,
    ROUND(AVG(totalprice), 2) AS average_order_value,
    MAX(totalprice) AS highest_order,
    MIN(totalprice) AS lowest_order
FROM ecommerce_orders;


-- =====================================================
-- 5. GROUP BY ANALYSIS
-- Purpose: Compare products, payments and order statuses.
-- =====================================================

-- Orders by product
SELECT
    product,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY product
ORDER BY total_orders DESC;


-- Order value by product
SELECT
    product,
    ROUND(SUM(totalprice), 2) AS total_order_value
FROM ecommerce_orders
GROUP BY product
ORDER BY total_order_value DESC;


-- Average order value by product
SELECT
    product,
    ROUND(AVG(totalprice), 2) AS average_order_value
FROM ecommerce_orders
GROUP BY product
ORDER BY average_order_value DESC;


-- Orders by payment method
SELECT
    paymentmethod,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY paymentmethod
ORDER BY total_orders DESC;


-- Orders by status
SELECT
    orderstatus,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY orderstatus
ORDER BY total_orders DESC;


-- Sales by referral source
SELECT
    referralsource,
    ROUND(SUM(totalprice), 2) AS total_order_value
FROM ecommerce_orders
GROUP BY referralsource
ORDER BY total_order_value DESC;


-- Coupon code analysis
SELECT
    couponcode,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY couponcode
ORDER BY total_orders DESC;


-- Monthly order analysis
SELECT
    DATE_TRUNC('month', date)::DATE AS month,
    COUNT(*) AS total_orders,
    ROUND(SUM(totalprice), 2) AS total_order_value
FROM ecommerce_orders
GROUP BY DATE_TRUNC('month', date)
ORDER BY month;


-- Yearly order analysis
SELECT
    EXTRACT(YEAR FROM date) AS order_year,
    COUNT(*) AS total_orders,
    ROUND(SUM(totalprice), 2) AS total_order_value
FROM ecommerce_orders
GROUP BY EXTRACT(YEAR FROM date)
ORDER BY order_year;


-- =====================================================
-- 6. HAVING ANALYSIS
-- Purpose: Filter aggregated results.
-- =====================================================

-- Products having more than 150 orders
SELECT
    product,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY product
HAVING COUNT(*) > 150;


-- Referral sources with order value above 100000
SELECT
    referralsource,
    SUM(totalprice) AS total_order_value
FROM ecommerce_orders
GROUP BY referralsource
HAVING SUM(totalprice) > 100000;


-- Payment methods having more than 200 orders
SELECT
    paymentmethod,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY paymentmethod
HAVING COUNT(*) > 200;


-- =====================================================
-- 7. BUSINESS INSIGHTS
-- Purpose: Answer real-world business questions.
-- =====================================================

-- Product generating highest order value
SELECT
    product,
    SUM(totalprice) AS total_order_value
FROM ecommerce_orders
GROUP BY product
ORDER BY total_order_value DESC
LIMIT 1;


-- Product having maximum number of orders
SELECT
    product,
    COUNT(*) AS total_orders
FROM ecommerce_orders
GROUP BY product
ORDER BY total_orders DESC
LIMIT 1;


-- Top 10 customers by spending
SELECT
    customerid,
    COUNT(*) AS total_orders,
    SUM(totalprice) AS total_spending
FROM ecommerce_orders
GROUP BY customerid
ORDER BY total_spending DESC
LIMIT 10;


-- Cancellation percentage
SELECT
    ROUND(
        COUNT(*) FILTER (WHERE orderstatus = 'Cancelled')
        * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage
FROM ecommerce_orders;


-- Return percentage
SELECT
    ROUND(
        COUNT(*) FILTER (WHERE orderstatus = 'Returned')
        * 100.0 / COUNT(*), 2
    ) AS return_percentage
FROM ecommerce_orders;


-- Delivered order value
SELECT
    SUM(totalprice) AS delivered_order_value
FROM ecommerce_orders
WHERE orderstatus = 'Delivered';


-- Most popular payment method for each product
WITH payment_analysis AS (
    SELECT
        product,
        paymentmethod,
        COUNT(*) AS total_orders,

        RANK() OVER (
            PARTITION BY product
            ORDER BY COUNT(*) DESC
        ) AS ranking

    FROM ecommerce_orders
    GROUP BY product, paymentmethod
)

SELECT
    product,
    paymentmethod,
    total_orders
FROM payment_analysis
WHERE ranking = 1;


-- =====================================================
-- 8. DATA QUALITY CHECKS
-- Purpose: Check duplicate records and data accuracy.
-- =====================================================

-- Check duplicate OrderIDs
SELECT
    orderid,
    COUNT(*) AS occurrences
FROM ecommerce_orders
GROUP BY orderid
HAVING COUNT(*) > 1;


-- Check missing values
SELECT
    COUNT(*) FILTER (WHERE customerid IS NULL)
        AS missing_customers,

    COUNT(*) FILTER (WHERE product IS NULL)
        AS missing_products,

    COUNT(*) FILTER (WHERE couponcode IS NULL)
        AS missing_coupons,

    COUNT(*) FILTER (WHERE totalprice IS NULL)
        AS missing_prices

FROM ecommerce_orders;


-- Check incorrect total price
SELECT *
FROM ecommerce_orders
WHERE ABS(totalprice - (quantity * unitprice)) > 0.02;


-- Check invalid quantities
SELECT *
FROM ecommerce_orders
WHERE quantity <= 0;


-- =====================================================
-- END OF PROJECT
-- =====================================================
