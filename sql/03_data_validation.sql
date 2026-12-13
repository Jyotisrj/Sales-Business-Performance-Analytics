-- Query 1: Check missing values
SELECT
    COUNT(*) AS total_records,
    SUM(CASE WHEN row_id IS NULL THEN 1 ELSE 0 END) AS missing_row_id,
    SUM(CASE WHEN order_id IS NULL THEN 1 ELSE 0 END) AS missing_order_id,
    SUM(CASE WHEN order_date IS NULL THEN 1 ELSE 0 END) AS missing_order_date,
    SUM(CASE WHEN ship_date IS NULL THEN 1 ELSE 0 END) AS missing_ship_date,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS missing_customer_id,
    SUM(CASE WHEN product_id IS NULL THEN 1 ELSE 0 END) AS missing_product_id,
    SUM(CASE WHEN sales IS NULL THEN 1 ELSE 0 END) AS missing_sales,
    SUM(CASE WHEN profit IS NULL THEN 1 ELSE 0 END) AS missing_profit,
    SUM(CASE WHEN postal_code IS NULL THEN 1 ELSE 0 END) AS missing_postal_code
FROM dbo.Global_Superstore_cleaned;

-- Query 2: Check duplicate Row IDs
SELECT
    row_id,
    COUNT(*) AS duplicate_count
FROM dbo.Global_Superstore_cleaned
GROUP BY row_id
HAVING COUNT(*) > 1;

-- Query 3: Check duplicate complete records
SELECT COUNT(*) AS duplicate_row_id_count
FROM (
    SELECT row_id
    FROM dbo.Global_Superstore_cleaned
    GROUP BY row_id
    HAVING COUNT(*) > 1
) AS duplicates;

-- Query 4: Check invalid date records
SELECT *
FROM dbo.Global_Superstore_cleaned
WHERE order_date IS NULL
   OR ship_date IS NULL
   OR ship_date < order_date;

-- Query 5: Check unusual numerical values
SELECT
    SUM(CASE WHEN sales < 0 THEN 1 ELSE 0 END) AS negative_sales,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END) AS invalid_quantity,
    SUM(CASE WHEN discount < 0 OR discount > 1 THEN 1 ELSE 0 END) AS invalid_discount,
    SUM(CASE WHEN shipping_cost < 0 THEN 1 ELSE 0 END) AS negative_shipping_cost
FROM dbo.Global_Superstore_cleaned;

-- Query 6: Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    MIN(ship_date) AS first_ship_date,
    MAX(ship_date) AS last_ship_date
FROM dbo.Global_Superstore_cleaned;
