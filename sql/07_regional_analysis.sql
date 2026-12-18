
USE Sales_Business_Analytics;
GO

-- =====================================================
-- PART 7: REGIONAL ANALYSIS
-- =====================================================

-- Query 1: Sales and profit by region
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM dbo.Global_Superstore_cleaned
GROUP BY region
ORDER BY total_sales DESC;


-- Query 2: Sales and profit by market
SELECT
    market,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM dbo.Global_Superstore_cleaned
GROUP BY market
ORDER BY total_sales DESC;


-- Query 3: Top 10 countries by sales
SELECT TOP 10
    country,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY country
ORDER BY total_sales DESC;


-- Query 4: Top 10 states by sales
SELECT TOP 10
    country,
    state,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY country, state
ORDER BY total_sales DESC;


-- Query 5: Top 10 cities by sales
SELECT TOP 10
    country,
    state,
    city,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY country, state, city
ORDER BY total_sales DESC;


-- Query 6: Lowest 10 regions by sales
SELECT TOP 10
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY region
ORDER BY total_sales ASC;


-- Query 7: Regional profitability classification
WITH RegionalProfit AS
(
    SELECT
        region,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM dbo.Global_Superstore_cleaned
    GROUP BY region
)
SELECT
    region,
    total_sales,
    total_profit,
    CASE
        WHEN total_profit > 0 THEN 'Profitable'
        WHEN total_profit < 0 THEN 'Loss-Making'
        ELSE 'Break-Even'
    END AS profitability_status
FROM RegionalProfit
ORDER BY total_profit DESC;


-- Query 8: Countries with negative total profit
SELECT
    country,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY country
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;


-- Query 9: Sales and profit by country and market
SELECT
    market,
    country,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY market, country
ORDER BY market, total_sales DESC;
