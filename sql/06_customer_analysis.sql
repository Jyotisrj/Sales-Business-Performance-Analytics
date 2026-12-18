
USE Sales_Business_Analytics;
GO

-- =========================================================
-- PART 6: CUSTOMER ANALYSIS
-- Table: dbo.Global_Superstore_cleaned
-- Purpose: Analyze customer sales, profit, orders and segments.
-- =========================================================


-- QUERY 1: Overall customer-level performance
-- Calculates total sales, profit, quantity and distinct orders
-- for every customer.

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC;


-- QUERY 2: Top 10 customers by sales
-- Identifies the customers who generate the highest revenue.

SELECT TOP 10
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC;


-- QUERY 3: Top 10 customers by profit
-- Identifies the customers who contribute the highest profit.

SELECT TOP 10
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC;


-- QUERY 4: Bottom 10 customers by profit
-- Identifies customers with the lowest total profit.
-- These customers may need further profitability analysis.

SELECT TOP 10
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_profit ASC;


-- QUERY 5: Customers with negative total profit
-- Finds customers whose overall business contribution
-- is loss-making.

SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- QUERY 6: Customer profitability classification
-- Classifies each customer as Profitable, Loss-Making
-- or Break-Even based on their total profit.
-- Counts each customer only once using customer_id.

WITH CustomerSummary AS
(
    SELECT
        customer_id,
        SUM(profit) AS total_profit
    FROM dbo.Global_Superstore_cleaned
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN total_profit > 0 THEN 'Profitable'
        WHEN total_profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END AS customer_status,
    COUNT(*) AS total_customers
FROM CustomerSummary
GROUP BY
    CASE
        WHEN total_profit > 0 THEN 'Profitable'
        WHEN total_profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END
ORDER BY total_customers DESC;


-- QUERY 7: Sales and profit by customer segment
-- Compares Consumer, Corporate and Home Office segments.
-- Shows sales, profit, orders and unique customers.

SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM dbo.Global_Superstore_cleaned
GROUP BY segment
ORDER BY total_sales DESC;


-- QUERY 8: Repeat customer analysis
-- A repeat customer is defined as a customer
-- who has placed more than one distinct order.

WITH CustomerOrders AS
(
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM dbo.Global_Superstore_cleaned
    GROUP BY customer_id
)
SELECT
    CASE
        WHEN total_orders > 1 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM CustomerOrders
GROUP BY
    CASE
        WHEN total_orders > 1 THEN 'Repeat Customer'
        ELSE 'One-Time Customer'
    END
ORDER BY total_customers DESC;


-- QUERY 9: Top 10 customers by number of orders
-- Identifies customers who place the highest number
-- of distinct orders.

SELECT TOP 10
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM dbo.Global_Superstore_cleaned
GROUP BY customer_id, customer_name
ORDER BY total_orders DESC;
GO

-- =========================================================
-- EXTRA VALIDATION: Check orders appearing in multiple segments
-- =========================================================

-- Identify orders associated with more than one segment.

SELECT
    order_id,
    COUNT(DISTINCT segment) AS segment_count
FROM dbo.Global_Superstore_cleaned
GROUP BY order_id
HAVING COUNT(DISTINCT segment) > 1
ORDER BY segment_count DESC;


-- Count how many order IDs appear in multiple segments.

WITH OrderSegment AS
(
    SELECT
        order_id,
        COUNT(DISTINCT segment) AS segment_count
    FROM dbo.Global_Superstore_cleaned
    GROUP BY order_id
)
SELECT
    COUNT(*) AS orders_in_multiple_segments
FROM OrderSegment
WHERE segment_count > 1;

-- Check the extra order counts, including orders with a missing segment.

WITH OrderSegment AS
(
    SELECT
        order_id,
        COUNT(DISTINCT segment) AS non_null_segment_count,
        MAX(CASE WHEN segment IS NULL THEN 1 ELSE 0 END) AS has_null_segment
    FROM dbo.Global_Superstore_cleaned
    GROUP BY order_id
)
SELECT
    SUM(
        CASE
            WHEN non_null_segment_count + has_null_segment > 1
            THEN non_null_segment_count + has_null_segment - 1
            ELSE 0
        END
    ) AS total_extra_segment_order_counts,

    SUM(has_null_segment) AS orders_with_null_segment
FROM OrderSegment;
