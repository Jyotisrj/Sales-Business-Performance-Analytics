
USE Sales_Business_Analytics;
GO

-- ============================================================
-- PART 5: CATEGORY AND PRODUCT PERFORMANCE ANALYSIS
-- Dataset: Global Superstore
-- Table: dbo.Global_Superstore_cleaned
-- Purpose: Analyze category, sub-category, and product performance.
-- ============================================================


-- ============================================================
-- QUERY 1: SALES AND PROFIT BY CATEGORY
-- Purpose:
-- Calculate total sales, profit, quantity sold, and distinct
-- orders for each product category.
-- This helps identify the strongest-performing categories.
-- ============================================================

SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY category
ORDER BY total_sales DESC;


-- ============================================================
-- QUERY 2: SALES AND PROFIT BY SUB-CATEGORY
-- Purpose:
-- Analyze the performance of individual sub-categories.
-- Compare their sales, profit, quantity, and distinct orders.
-- This helps identify strong and weak product segments.
-- ============================================================

SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY
    category,
    sub_category
ORDER BY
    category,
    total_sales DESC;


-- ============================================================
-- QUERY 3: TOP 10 PRODUCTS BY SALES
-- Purpose:
-- Identify the ten products generating the highest total sales.
-- This helps determine the products contributing most to revenue.
-- ============================================================

SELECT TOP 10
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM dbo.Global_Superstore_cleaned
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC;


-- ============================================================
-- QUERY 4: TOP 10 PRODUCTS BY PROFIT
-- Purpose:
-- Identify the ten products generating the highest total profit.
-- This helps identify the most profitable products.
-- ============================================================

SELECT TOP 10
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM dbo.Global_Superstore_cleaned
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit DESC;


-- ============================================================
-- QUERY 5: BOTTOM 10 PRODUCTS BY PROFIT
-- Purpose:
-- Identify the ten products with the lowest total profit.
-- This includes products with losses and products with
-- very low positive profits.
-- This helps identify products requiring attention.
-- ============================================================

SELECT TOP 10
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM dbo.Global_Superstore_cleaned
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit ASC;


-- ============================================================
-- QUERY 6: PRODUCTS GENERATING LOSSES
-- Purpose:
-- Find all products whose combined profit is negative.
-- This helps identify products that are causing financial losses.
-- ============================================================

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity
FROM dbo.Global_Superstore_cleaned
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- ============================================================
-- QUERY 7: COUNT OF PROFITABLE, LOSS-MAKING AND BREAK-EVEN PRODUCTS
-- Purpose:
-- Classify products based on their overall profit.
-- Profitable: Total profit greater than zero.
-- Loss-Making: Total profit less than zero.
-- Break-Even: Total profit equal to zero.
-- This provides an overall view of product profitability.
-- ============================================================

WITH ProductProfit AS
(
    SELECT
        product_id,
        SUM(profit) AS total_profit
    FROM dbo.Global_Superstore_cleaned
    GROUP BY product_id
)

SELECT
    CASE
        WHEN total_profit > 0 THEN 'Profitable'
        WHEN total_profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END AS product_status,
    COUNT(*) AS product_count
FROM ProductProfit
GROUP BY
    CASE
        WHEN total_profit > 0 THEN 'Profitable'
        WHEN total_profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END
ORDER BY product_count DESC;


-- ============================================================
-- END OF PART 5: CATEGORY AND PRODUCT PERFORMANCE ANALYSIS
-- ============================================================
