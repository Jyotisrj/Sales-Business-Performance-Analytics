# SQL Time Series Analysis Report

## 1. Objective

Analyze historical business performance using SQL Server by examining yearly, quarterly, monthly and seasonal trends in sales, profit, orders and quantity sold.

## 2. Yearly Performance

The analysis shows continuous growth from 2011 to 2014.

| Year | Total Sales | Total Profit | Total Orders | Quantity Sold |
|---|---:|---:|---:|---:|
| 2011 | $2,259,450.89 | $248,940.81 | 4,440 | 31,443 |
| 2012 | $2,677,438.69 | $307,415.28 | 5,343 | 38,111 |
| 2013 | $3,405,746.44 | $406,935.23 | 6,721 | 48,136 |
| 2014 | $4,299,865.86 | $504,165.97 | 8,531 | 60,622 |

2014 recorded the highest sales, profit, orders and quantity sold.

## 3. Year-over-Year Sales Growth

| Year | Sales Growth |
|---|---:|
| 2012 | 18.50% |
| 2013 | 27.20% |
| 2014 | 26.25% |

The highest annual sales growth occurred in 2013, at approximately 27.20%.

## 4. Quarterly Performance

The fourth quarter recorded the highest sales in each year.

The strongest quarter was Q4 2014, with sales of $1,481,189.35 and profit of $167,982.94.

This indicates that the final quarter was an important period for business performance throughout the analyzed years.

## 5. Monthly Performance

When combining the same calendar months across all four years:

- December recorded the highest sales of $1,580,780.77.
- November recorded sales of $1,551,277.34.
- September recorded sales of $1,437,380.11.
- February recorded the lowest sales of $543,739.38.

November generated the highest combined monthly profit of $175,449.48.

## 6. Best and Lowest-Performing Months

Based on individual year-month combinations:

- Highest sales: November 2014, $555,279.03.
- Second-highest sales: December 2014, $503,143.69.
- Lowest sales: February 2011, $91,152.16.

The highest-performing months were concentrated in 2014.

## 7. Seasonal Sales Analysis

The analysis grouped months into four calendar seasons.

| Season | Total Sales | Total Profit | Total Orders |
|---|---:|---:|---:|
| Autumn | $4,156,841.83 | $503,157.03 | 8,416 |
| Summer | $3,312,931.75 | $377,003.62 | 6,678 |
| Winter | $2,799,653.82 | $315,185.71 | 5,507 |
| Spring | $2,373,074.49 | $272,110.94 | 4,940 |

Autumn recorded the highest sales and profit, while Spring recorded the lowest.

The seasonal classification is based on the calendar-month grouping defined in the SQL query.

## 8. Quantity Sold Analysis

Total quantity sold increased from 31,443 units in 2011 to 60,622 units in 2014.

This indicates a consistent increase in product quantity sold throughout the analyzed period.

## 9. Key Findings

1. Sales and profit increased every year from 2011 to 2014.
2. 2014 was the strongest year across the main business metrics.
3. 2013 recorded the highest year-over-year sales growth.
4. Q4 was the strongest quarter in every year.
5. December had the highest combined monthly sales.
6. November had the highest combined monthly profit.
7. Autumn recorded the highest sales and profit under the selected seasonal grouping.
8. Quantity sold increased every year.

## 10. Conclusion

The time series analysis highlights consistent business growth between 2011 and 2014. Sales, profit, orders and quantity sold all increased during this period. The fourth quarter and the months of November and December were particularly strong. These findings can help the business understand historical performance and identify important periods for future sales planning.