USE Sales_Business_Analytics;
GO

-- Query 1: Check total records
SELECT
    COUNT(*) AS total_records
FROM dbo.Global_Superstore_cleaned;

-- Query 2: View the first 10 records
SELECT TOP 10 *
FROM dbo.Global_Superstore_cleaned;

-- Query 3: Count unique orders and customers
SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT product_id) AS total_products
FROM dbo.Global_Superstore_cleaned;

-- Query 4: Check the date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    MIN(ship_date) AS first_ship_date,
    MAX(ship_date) AS last_ship_date
FROM dbo.Global_Superstore_cleaned;

-- Query 5: Explore categorical columns
-- Available categories
SELECT DISTINCT category
FROM dbo.Global_Superstore_cleaned;

-- Available customer segments
SELECT DISTINCT segment
FROM dbo.Global_Superstore_cleaned;

-- Available regions
SELECT DISTINCT region
FROM dbo.Global_Superstore_cleaned;

-- Available markets
SELECT DISTINCT market
FROM dbo.Global_Superstore_cleaned;