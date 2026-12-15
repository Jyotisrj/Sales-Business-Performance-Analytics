-- KPI Analysis
-- Query 1: Total Sales
SELECT
    SUM(sales) AS total_sales
FROM dbo.Global_Superstore_cleaned;

-- Query 2: Total Profit
SELECT
    SUM(profit) AS total_profit
FROM dbo.Global_Superstore_cleaned;

-- Query 3: Total Orders
-- note: one order can contain multiple product rows, so i used COUNT(DISTINCT order_id)
SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned;

-- Query 4: Total Customers
SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM dbo.Global_Superstore_cleaned;

-- Query 5: Total Quantity Sold
SELECT
    SUM(quantity) AS total_quantity_sold
FROM dbo.Global_Superstore_cleaned;

--Query 6: Average Order Value (AOV)
-- Formula:  AOV = Total Sales / Total Orders
SELECT
    SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0) AS average_order_value
FROM dbo.Global_Superstore_cleaned;

-- Query 7: Profit Margin
-- Formula: Profit Margin = [(Total Profit)/(Total Sales)]*100
SELECT
    SUM(profit) * 100.0 / NULLIF(SUM(sales), 0) AS profit_margin_percentage
FROM dbo.Global_Superstore_cleaned;


-- Combine all KPIs into one query
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_quantity_sold,

    CAST(
        SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0)
        AS DECIMAL(18,2)
    ) AS average_order_value,

    CAST(
        SUM(profit) * 100.0 / NULLIF(SUM(sales), 0)
        AS DECIMAL(10,2)
    ) AS profit_margin_percentage

FROM dbo.Global_Superstore_cleaned;
