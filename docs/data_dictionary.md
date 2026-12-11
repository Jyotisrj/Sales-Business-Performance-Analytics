# Data Dictionary

## Dataset Name
Global Superstore

## Dataset Overview
The dataset contains 51,290 records and 24 columns related to orders, customers, products, sales, profit, shipping and geographical information.

## Column Descriptions

| Column Name | Data Type | Description |
|---|---|---|
| row_id | Integer | Unique identifier for each row in the dataset. |
| order_id | String | Unique identifier for an order. Multiple rows can belong to the same order. |
| order_date | Date | Date when the order was placed. |
| ship_date | Date | Date when the order was shipped. |
| ship_mode | String | Shipping method selected for the order. |
| customer_id | String | Unique identifier for a customer. |
| customer_name | String | Name of the customer. |
| segment | String | Customer segment, such as Consumer, Corporate or Home Office. |
| city | String | City where the customer or order is associated. |
| state | String | State or province associated with the order. |
| country | String | Country associated with the order. |
| postal_code | Integer (nullable) | Postal code associated with the location. Some values are missing. |
| market | String | Market grouping associated with the order. |
| region | String | Geographical sales region. |
| product_id | String | Unique identifier for a product. |
| category | String | Main product category. |
| sub_category | String | Product sub-category. |
| product_name | String | Name of the product. |
| sales | Float | Sales amount recorded for the order line. |
| quantity | Integer | Number of product units sold. |
| discount | Float | Discount applied to the order line. |
| profit | Float | Profit or loss recorded for the order line. |
| shipping_cost | Float | Shipping cost associated with the order line. |
| order_priority | String | Priority level assigned to the order. |

## Data Granularity

Each row represents an order line or product line, not necessarily one complete order. Therefore, the same Order ID can appear in multiple rows when an order contains multiple products.

## Important Notes

- The dataset contains 51,290 rows and 24 columns.
- Postal Code contains missing values for some records.
- Repeated Order IDs are expected because an order may contain multiple products.
- Negative profit values represent losses and should be retained.
- Sales, profit, quantity, discount and shipping cost are used for business performance analysis.

## Purpose of the Data Dictionary

This document provides a reference for understanding the dataset columns, their meanings and their roles in the sales and business performance analysis.