
# Data Exploration Findings

## Dataset Overview

- Dataset: Global Superstore
- Total Records: 51,290
- Total Columns: 24
- Duplicate Rows: 0

## Missing Values

The Postal Code column contains 41,296 missing values, representing approximately 80.52% of the dataset.

All other columns have no missing values.

## Data Type Observations

- Order Date and Ship Date are currently stored as strings.
- Postal Code is stored as float64 because it contains missing values.
- Sales, Profit, Quantity, Discount, and Shipping Cost are numeric columns.

## Initial Observations

- The dataset contains sales, customer, product, shipping, and geographical information.
- There are 13 unique regions.
- There are 147 unique countries.
- No completely duplicated records were found.

## Next Steps

- Investigate missing Postal Code values.
- Validate date columns.
- Check numeric values and data consistency.
- Prepare the cleaned dataset.
