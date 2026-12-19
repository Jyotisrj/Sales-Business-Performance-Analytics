
USE Sales_Business_Analytics;
GO

-- ============================================================
-- PART 8: TIME SERIES ANALYSIS
-- Project: Sales & Business Performance Analytics
-- ============================================================


-- ============================================================
-- QUERY 1: YEARLY SALES AND PROFIT
-- Purpose: Analyze yearly business performance.
-- ============================================================

SELECT
    YEAR(order_date) AS order_year,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(quantity) AS total_quantity_sold
FROM dbo.Global_Superstore_cleaned
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- ============================================================
-- QUERY 2: QUARTERLY SALES AND PROFIT
-- Purpose: Compare sales and profit across quarters.
-- ============================================================

SELECT
    YEAR(order_date) AS order_year,
    DATEPART(QUARTER, order_date) AS order_quarter,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY
    YEAR(order_date),
    DATEPART(QUARTER, order_date)
ORDER BY
    order_year,
    order_quarter;


-- ============================================================
-- QUERY 3: MONTHLY SALES AND PROFIT
-- Purpose: Analyze monthly performance for each year.
-- ============================================================

SELECT
    YEAR(order_date) AS order_year,
    MONTH(order_date) AS order_month,
    DATENAME(MONTH, order_date) AS month_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY
    YEAR(order_date),
    MONTH(order_date),
    DATENAME(MONTH, order_date)
ORDER BY
    order_year,
    order_month;


-- ============================================================
-- QUERY 4: YEAR-OVER-YEAR SALES GROWTH
-- Purpose: Calculate the percentage change in sales
-- compared with the previous year.
-- ============================================================

WITH YearlySales AS
(
    SELECT
        YEAR(order_date) AS order_year,
        SUM(sales) AS total_sales
    FROM dbo.Global_Superstore_cleaned
    GROUP BY YEAR(order_date)
),
SalesGrowth AS
(
    SELECT
        order_year,
        total_sales,
        LAG(total_sales) OVER (ORDER BY order_year)
            AS previous_year_sales
    FROM YearlySales
)
SELECT
    order_year,
    total_sales,
    previous_year_sales,
    CASE
        WHEN previous_year_sales IS NULL
          OR previous_year_sales = 0
            THEN NULL
        ELSE
            ((total_sales - previous_year_sales)
             / previous_year_sales) * 100
    END AS sales_growth_percentage
FROM SalesGrowth
ORDER BY order_year;


-- ============================================================
-- QUERY 5: MONTHLY ORDER TRENDS ACROSS ALL YEARS
-- Purpose: Compare the same calendar month across years
-- combined together.
-- ============================================================

SELECT
    MONTH(order_date) AS order_month,
    DATENAME(MONTH, order_date) AS month_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY
    MONTH(order_date),
    DATENAME(MONTH, order_date)
ORDER BY order_month;


-- ============================================================
-- QUERY 6A: TOP 10 BEST-PERFORMING MONTHS
-- Purpose: Find the 10 year-month combinations with
-- the highest sales.
-- ============================================================

WITH MonthlySales AS
(
    SELECT
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        DATENAME(MONTH, order_date) AS month_name,
        SUM(sales) AS total_sales
    FROM dbo.Global_Superstore_cleaned
    GROUP BY
        YEAR(order_date),
        MONTH(order_date),
        DATENAME(MONTH, order_date)
)
SELECT TOP 10
    order_year,
    month_name,
    total_sales
FROM MonthlySales
ORDER BY
    total_sales DESC,
    order_year,
    order_month;


-- ============================================================
-- QUERY 6B: TOP 10 LOWEST-PERFORMING MONTHS
-- Purpose: Find the 10 year-month combinations with
-- the lowest sales.
-- ============================================================

WITH MonthlySales AS
(
    SELECT
        YEAR(order_date) AS order_year,
        MONTH(order_date) AS order_month,
        DATENAME(MONTH, order_date) AS month_name,
        SUM(sales) AS total_sales
    FROM dbo.Global_Superstore_cleaned
    GROUP BY
        YEAR(order_date),
        MONTH(order_date),
        DATENAME(MONTH, order_date)
)
SELECT TOP 10
    order_year,
    month_name,
    total_sales
FROM MonthlySales
ORDER BY
    total_sales ASC,
    order_year,
    order_month;


-- ============================================================
-- QUERY 7: SEASONAL SALES PATTERNS
-- Purpose: Compare sales and profit across calendar
-- seasons using the following month grouping:
-- Winter: December, January, February
-- Spring: March, April, May
-- Summer: June, July, August
-- Autumn: September, October, November
-- ============================================================

SELECT
    CASE
        WHEN MONTH(order_date) IN (12, 1, 2)
            THEN 'Winter'
        WHEN MONTH(order_date) IN (3, 4, 5)
            THEN 'Spring'
        WHEN MONTH(order_date) IN (6, 7, 8)
            THEN 'Summer'
        ELSE 'Autumn'
    END AS season,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders
FROM dbo.Global_Superstore_cleaned
GROUP BY
    CASE
        WHEN MONTH(order_date) IN (12, 1, 2)
            THEN 'Winter'
        WHEN MONTH(order_date) IN (3, 4, 5)
            THEN 'Spring'
        WHEN MONTH(order_date) IN (6, 7, 8)
            THEN 'Summer'
        ELSE 'Autumn'
    END
ORDER BY total_sales DESC;


-- ============================================================
-- QUERY 8: YEARLY QUANTITY SOLD
-- Purpose: Analyze changes in product quantity sold
-- across different years.
-- ============================================================

SELECT
    YEAR(order_date) AS order_year,
    SUM(quantity) AS total_quantity_sold
FROM dbo.Global_Superstore_cleaned
GROUP BY YEAR(order_date)
ORDER BY order_year;


-- ============================================================
-- END OF PART 8: TIME SERIES ANALYSIS
-- ============================================================
