# SQL Advanced Business Analysis Report

## 1. Objective

The objective of this analysis was to investigate the relationship between discounts, profitability, shipping modes, order priority, and order-to-ship duration using SQL Server.

The analysis was performed on the `dbo.Global_Superstore_cleaned` table containing 51,290 records.

## 2. Discount Analysis

The discount analysis showed a clear difference in profitability across discount levels.

- Transactions without discounts generated approximately $6.99 million in sales and $1.77 million in profit.
- The profit margin decreased as discount levels increased.
- Transactions with discounts above 30% generated approximately $1.74 million in sales but resulted in a loss of approximately $813,212.
- The profit margin for the above-30% discount group was approximately -46.83%.

**Finding:** Higher discount levels, particularly above 30%, were associated with substantial losses in the dataset.

## 3. Category Performance

Technology generated the highest sales and profit among the three product categories.

- Technology sales: approximately $4.74 million.
- Technology profit: approximately $663,779.
- Office Supplies profit margin: approximately 13.69%.
- Furniture profit margin: approximately 6.94%.

**Finding:** Technology was the strongest category in terms of overall sales and profit, while Furniture had the lowest profit margin.

## 4. Shipping Mode Analysis

Standard Class generated the highest sales and profit.

- Standard Class sales: approximately $7.58 million.
- Standard Class profit: approximately $890,596.
- Standard Class average shipping cost per record: approximately $19.97.
- Same Day average shipping cost per record: approximately $42.94.
- Same Day average order-to-ship duration: approximately 0.04 days.

**Finding:** Standard Class contributed the most sales and profit, while Same Day had the shortest order-to-ship duration and highest average shipping cost per record.

## 5. Order Priority Analysis

Medium priority orders generated the highest sales and profit.

- Medium priority sales: approximately $7.28 million.
- Medium priority profit: approximately $864,204.
- Critical priority average order-to-ship duration: approximately 1.81 days.
- Low priority average order-to-ship duration: approximately 6.48 days.

**Finding:** Medium priority represented the largest business contribution, while Low priority orders had the longest average order-to-ship duration.

## 6. Order-to-Ship Duration Analysis

The overall average order-to-ship duration was approximately 3.97 days.

- Same Day: 2,600 records.
- 1–2 Days: 8,688 records.
- 3–5 Days: 30,690 records.
- 6–10 Days: 9,312 records.

The maximum recorded order-to-ship duration was 7 days.

**Finding:** Most records were shipped within 3–5 days of the order date.

## 7. Sub-Category Discount and Profitability

The sub-category analysis highlighted differences in profitability.

- Copiers generated the highest profit, approximately $258,568.
- Paper achieved a profit margin of approximately 24.24%.
- Tables generated a loss of approximately $64,083.
- Tables had a negative profit margin of approximately -8.46%.

**Finding:** Tables require further profitability investigation, while Copiers and Paper demonstrated stronger profitability.

## 8. High-Discount Loss Analysis

Records with discounts above 20% and negative profit were examined.

- Loss-making records: 11,207.
- Affected orders: 6,522.
- Total sales: approximately $1.94 million.
- Total profit: approximately -$886,434.
- Average discount: approximately 49.05%.

**Finding:** High-discount loss-making records represent an important area for discount and pricing review.

## 9. Overall Shipping Summary

- Total shipping cost: approximately $1,352,820.69.
- Average shipping cost per record: approximately $26.38.
- Average order-to-ship duration: approximately 3.97 days.
- Minimum duration: 0 days.
- Maximum duration: 7 days.

## 10. Business Recommendations

1. Review discount policies, particularly discounts above 30%, to reduce potential losses.
2. Investigate the profitability of the Tables sub-category.
3. Continue monitoring Technology because it contributes strongly to sales and profit.
4. Compare shipping costs across shipping modes before making operational changes.
5. Monitor order-to-ship duration across order priority levels.
6. Evaluate product profitability alongside sales volume instead of focusing on sales alone.

## 11. Conclusion

The advanced SQL analysis identified important relationships between discount levels, profitability, shipping modes, order priority, and shipping duration.

The findings indicate that high discount levels can be associated with significant losses, while Technology and Standard Class contribute strongly to overall business performance.

These results can support further analysis and the development of interactive Power BI dashboards.

**Note:** Order-to-ship duration is calculated using the difference between Order Date and Ship Date. It does not represent the actual time taken for delivery to the customer.