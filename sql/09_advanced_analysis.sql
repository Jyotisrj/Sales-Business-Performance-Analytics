
USE Sales_Business_Analytics;
GO

-- ============================================================
-- PART 9: ADVANCED BUSINESS ANALYSIS
-- Table: dbo.Global_Superstore_cleaned
-- ============================================================


-- ------------------------------------------------------------
-- QUERY 1: Overall performance by discount band
-- Purpose:
-- Understand how sales and profit change across discount levels.
-- ------------------------------------------------------------

SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.10 THEN '0% to 10%'
        WHEN discount > 0.10 AND discount <= 0.20 THEN '10% to 20%'
        WHEN discount > 0.20 AND discount <= 0.30 THEN '20% to 30%'
        ELSE 'Above 30%'
    END AS discount_band,

    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    AVG(discount) AS average_discount,
    CASE
        WHEN SUM(sales) = 0 THEN 0
        ELSE SUM(profit) * 100.0 / SUM(sales)
    END AS profit_margin_percentage

FROM dbo.Global_Superstore_cleaned
GROUP BY
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.10 THEN '0% to 10%'
        WHEN discount > 0.10 AND discount <= 0.20 THEN '10% to 20%'
        WHEN discount > 0.20 AND discount <= 0.30 THEN '20% to 30%'
        ELSE 'Above 30%'
    END
ORDER BY
    MIN(discount);


-- ------------------------------------------------------------
-- QUERY 2: Discount performance by product category
-- Purpose:
-- Compare discount levels and profitability across categories.
-- ------------------------------------------------------------

SELECT
    category,
    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(discount) AS average_discount,
    CASE
        WHEN SUM(sales) = 0 THEN 0
        ELSE SUM(profit) * 100.0 / SUM(sales)
    END AS profit_margin_percentage

FROM dbo.Global_Superstore_cleaned
GROUP BY category
ORDER BY total_sales DESC;


-- ------------------------------------------------------------
-- QUERY 3: Shipping mode performance
-- Purpose:
-- Compare sales, profit, shipping costs and order-to-ship
-- duration for each shipping mode.
-- Note: Ship Date is not a customer delivery date.
-- ------------------------------------------------------------

SELECT
    ship_mode,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(shipping_cost) AS total_shipping_cost,
    AVG(shipping_cost) AS average_shipping_cost,
    AVG(
        CAST(DATEDIFF(day, order_date, ship_date) AS DECIMAL(10,2))
    ) AS average_order_to_ship_days,
    CASE
        WHEN SUM(sales) = 0 THEN 0
        ELSE SUM(shipping_cost) * 100.0 / SUM(sales)
    END AS shipping_cost_percentage_of_sales

FROM dbo.Global_Superstore_cleaned
GROUP BY ship_mode
ORDER BY total_sales DESC;


-- ------------------------------------------------------------
-- QUERY 4: Order priority analysis
-- Purpose:
-- Compare sales, profit, quantity and shipping costs
-- across different order priority levels.
-- ------------------------------------------------------------

SELECT
    order_priority,
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    SUM(quantity) AS total_quantity,
    SUM(shipping_cost) AS total_shipping_cost,
    AVG(
        CAST(DATEDIFF(day, order_date, ship_date) AS DECIMAL(10,2))
    ) AS average_order_to_ship_days

FROM dbo.Global_Superstore_cleaned
GROUP BY order_priority
ORDER BY total_orders DESC;


-- ------------------------------------------------------------
-- QUERY 5: Analysis of order-to-ship duration
-- Purpose:
-- Group records by the number of days between order date
-- and ship date.
-- ------------------------------------------------------------

WITH ShippingDuration AS
(
    SELECT
        order_id,
        sales,
        profit,
        quantity,
        DATEDIFF(day, order_date, ship_date) AS order_to_ship_days

    FROM dbo.Global_Superstore_cleaned
)

SELECT
    CASE
        WHEN order_to_ship_days = 0 THEN 'Same Day'
        WHEN order_to_ship_days BETWEEN 1 AND 2 THEN '1-2 Days'
        WHEN order_to_ship_days BETWEEN 3 AND 5 THEN '3-5 Days'
        WHEN order_to_ship_days BETWEEN 6 AND 10 THEN '6-10 Days'
        ELSE 'More Than 10 Days'
    END AS shipping_duration_band,

    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(CAST(order_to_ship_days AS DECIMAL(10,2)))
        AS average_order_to_ship_days

FROM ShippingDuration
GROUP BY
    CASE
        WHEN order_to_ship_days = 0 THEN 'Same Day'
        WHEN order_to_ship_days BETWEEN 1 AND 2 THEN '1-2 Days'
        WHEN order_to_ship_days BETWEEN 3 AND 5 THEN '3-5 Days'
        WHEN order_to_ship_days BETWEEN 6 AND 10 THEN '6-10 Days'
        ELSE 'More Than 10 Days'
    END
ORDER BY
    MIN(order_to_ship_days);


-- ------------------------------------------------------------
-- QUERY 6: Sub-category discount and profitability analysis
-- Purpose:
-- Identify sub-categories with high average discounts
-- and compare their overall profit.
-- ------------------------------------------------------------

SELECT
    category,
    sub_category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(discount) AS average_discount,
    COUNT(*) AS total_records,
    CASE
        WHEN SUM(sales) = 0 THEN 0
        ELSE SUM(profit) * 100.0 / SUM(sales)
    END AS profit_margin_percentage

FROM dbo.Global_Superstore_cleaned
GROUP BY
    category,
    sub_category
ORDER BY average_discount DESC;


-- ------------------------------------------------------------
-- QUERY 7: Records with high discounts and negative profit
-- Purpose:
-- Measure the sales and profit associated with records
-- receiving discounts greater than 20% and making a loss.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS loss_making_records,
    COUNT(DISTINCT order_id) AS affected_orders,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(discount) AS average_discount,
    SUM(quantity) AS total_quantity

FROM dbo.Global_Superstore_cleaned
WHERE discount > 0.20
  AND profit < 0;


-- ------------------------------------------------------------
-- QUERY 8: Profitability by discount band and category
-- Purpose:
-- Compare the impact of discount bands within each category.
-- ------------------------------------------------------------

SELECT
    category,

    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.10 THEN '0% to 10%'
        WHEN discount > 0.10 AND discount <= 0.20 THEN '10% to 20%'
        WHEN discount > 0.20 AND discount <= 0.30 THEN '20% to 30%'
        ELSE 'Above 30%'
    END AS discount_band,

    COUNT(*) AS total_records,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    AVG(discount) AS average_discount

FROM dbo.Global_Superstore_cleaned
GROUP BY
    category,
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount > 0 AND discount <= 0.10 THEN '0% to 10%'
        WHEN discount > 0.10 AND discount <= 0.20 THEN '10% to 20%'
        WHEN discount > 0.20 AND discount <= 0.30 THEN '20% to 30%'
        ELSE 'Above 30%'
    END
ORDER BY
    category,
    MIN(discount);


-- ------------------------------------------------------------
-- QUERY 9: Overall shipping cost and order-to-ship summary
-- Purpose:
-- Calculate overall shipping cost and average time
-- between order date and ship date.
-- ------------------------------------------------------------

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    SUM(shipping_cost) AS total_shipping_cost,
    AVG(shipping_cost) AS average_shipping_cost,
    AVG(
        CAST(DATEDIFF(day, order_date, ship_date) AS DECIMAL(10,2))
    ) AS average_order_to_ship_days,
    MIN(DATEDIFF(day, order_date, ship_date))
        AS minimum_order_to_ship_days,
    MAX(DATEDIFF(day, order_date, ship_date))
        AS maximum_order_to_ship_days

FROM dbo.Global_Superstore_cleaned;
GO
