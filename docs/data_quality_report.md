
# Data Quality Analysis Report

## 1. Dataset Overview

- Dataset: Global Superstore
- Total Records: 51,290
- Total Columns: 24
- Completely Duplicate Rows: 0

## 2. Missing Values Analysis

The Postal Code column contains 41,296 missing values (80.52%).

The other columns contain no missing values.

The missing Postal Code values are distributed across multiple countries. The top 20 countries examined by missing-value count each showed 100% missing Postal Codes.

Decision:
- Retain all records.
- Do not replace missing Postal Codes with zero.
- Preserve missing values for further consideration.

## 3. Date Validation

- Invalid Order Dates: 0
- Invalid Ship Dates: 0
- Earliest Order Date: 2011-01-01
- Latest Order Date: 2014-12-31
- Earliest Ship Date: 2011-01-03
- Latest Ship Date: 2015-01-07
- Ship Date Before Order Date: 0

Date columns will be converted to datetime format during cleaning.

## 4. Numerical Data Quality

### Negative Values
- Sales: 0
- Profit: 12,544
- Quantity: 0
- Discount: 0
- Shipping Cost: 0

Negative Profit values are retained because they represent potential business losses.

### Zero Values
- Profit: 668
- Discount: 29,009
- Shipping Cost: 2

Zero Discount and zero Profit values will be retained.

The two zero Shipping Cost records will also be retained pending further investigation.

## 5. Discount and Quantity Validation

- Minimum Discount: 0.00
- Maximum Discount: 0.85
- Discounts outside the 0–1 range: 0
- Minimum Quantity: 1
- Non-positive Quantity records: 0

## 6. Order ID Analysis

- Total Records: 51,290
- Unique Order IDs: 25,035
- Repeated Order ID Records: 26,255
- Orders with Multiple Product Records: 12,778

Repeated Order IDs are expected because one order can contain multiple products.

No Order ID records will be removed based only on repeated IDs.

## 7. Initial Data Quality Decisions

- Preserve the original raw dataset.
- Retain negative and zero Profit values.
- Retain valid zero Discount values.
- Retain the two zero Shipping Cost records.
- Do not remove repeated Order IDs.
- Investigate Postal Code missing values further if needed.
- Convert date columns to datetime format during cleaning.

## 8. Next Steps

The next stage will involve:
- Cleaning and standardizing column data types.
- Converting date columns.
- Reviewing missing Postal Code values.
- Validating numerical fields.
- Saving a separate cleaned dataset.

