# SQL Customer Analysis Report

## 1. Objective
Analyze customer-level sales, profitability, purchasing behavior, and customer segment performance using SQL Server.

## 2. Overall Customer Analysis
- Total unique customers: 1,590
- Profitable customers: 1,292
- Loss-making customers: 297
- Break-even customers: 1

## 3. Top and Bottom Customers

**Highest sales:** Tom Ashbrook
- Sales: $35,668.12
- Profit: $6,274.99
- Orders: 25

**Highest profit:** Tamara Chand
- Sales: $34,218.27
- Profit: $8,787.47
- Orders: 28

**Lowest profit:** Cindy Stewart
- Sales: $11,535.25
- Profit: -$6,437.37
- Orders: 16

The customer with the highest sales is not the same as the customer generating the highest profit.

## 4. Customer Segment Analysis

| Segment | Sales | Profit | Customers |
|---|---:|---:|---:|
| Consumer | $6,507,949.41 | $749,239.78 | 818 |
| Corporate | $3,824,697.52 | $441,208.33 | 476 |
| Home Office | $2,309,854.97 | $277,009.18 | 296 |

Consumer customers contribute the highest sales and profit among the three segments.

## 5. Customer Purchasing Behavior
- Repeat customers: 1,580
- One-time customers: 10

Most customers placed more than one distinct order during the analyzed period.

## 6. Order Count Validation
The overall dataset contains 25,035 distinct orders. However, the sum of distinct orders across customer segments is 25,464.

Further validation identified 429 extra segment-order counts caused by orders associated with multiple segments. There are no orders with a NULL segment.

Therefore, segment-level distinct order counts overlap and should not be added together to calculate the overall number of orders.

## 7. Key Findings
1. Consumer is the largest customer segment by sales and profit.
2. Tamara Chand generated the highest total customer profit.
3. Tom Ashbrook generated the highest total customer sales.
4. A total of 297 customers generated negative overall profit.
5. Most customers were repeat customers.
6. Segment-level order counts overlap because some order IDs appear under multiple segments.

## 8. Conclusion
The customer analysis highlights differences in customer sales contribution, profitability, and purchasing behavior. Consumer customers are the strongest segment by sales and profit, while the loss-making customer analysis identifies areas where the business may need to investigate pricing, discounts, and profitability.