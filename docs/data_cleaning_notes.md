# Data Cleaning Notes

## Project
Sales & Business Performance Analytics Dashboard

## Dataset
Global Superstore

## Original Dataset
- Rows: 51,290
- Columns: 24
- File: Global_Superstore.xlsx

## Data Cleaning Activities

1. Standardized column names to lowercase and replaced spaces with underscores.
2. Renamed `sub-category` to `sub_category`.
3. Converted Order Date and Ship Date into datetime format.
4. Converted Postal Code into nullable integer format.
5. Validated numerical column data types.
6. Removed leading and trailing spaces from text columns.
7. Checked missing values and duplicate records.
8. Validated date consistency.

## Data Quality Findings

- Total records: 51,290
- Total columns: 24
- Duplicate rows: 0
- Missing Postal Codes: 41,296
- Missing values in other columns: 0
- Invalid order dates: 0
- Invalid ship dates: 0
- Ship dates before order dates: 0

## Handling Decisions

- Missing Postal Codes were retained because they are expected for many international records.
- Negative Profit values were retained because they represent business losses.
- Zero Profit and zero Discount values were retained.
- Original raw data was not modified.

## Output

The cleaned dataset is prepared in the Python DataFrame and will be saved separately in `data/processed/`.

## Status
 Data Cleaning Completed.
