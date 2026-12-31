# Retail Sales Analysis — Business Insights

## 1. Project Overview

This project analyzes 500 retail sales records using MySQL to evaluate sales performance, profitability, product contribution, geographical performance, order status, and discount patterns.

## 2. Overall Business Performance

| Metric | Result |
|---|---:|
| Total Orders | 500 |
| Total Sales | ₹1,98,45,012.85 |
| Total Profit | ₹16,44,029.66 |
| Overall Profit Margin | 8.28% |
| Delivered Orders | 319 |

Delivered orders generated ₹1,32,38,205.60 in sales and ₹23,40,441.40 in profit, achieving a 17.68% profit margin.

## 3. Key Business Findings

### Monthly Performance
- March recorded the highest delivered sales at approximately ₹16.89 lakh.
- March also generated the highest monthly profit at approximately ₹2.99 lakh.
- October had the highest number of delivered orders (34).
- July recorded the lowest delivered sales at approximately ₹7.21 lakh.

### Category Performance
- Electronics dominated the business, generating approximately ₹1.16 crore in delivered sales.
- Electronics contributed approximately 87% of delivered revenue.
- Stationery recorded the highest profit margin at 18.38%, but its overall revenue contribution was very small.

### Product Performance
- Laptop was the leading product, generating approximately ₹65.85 lakh in delivered sales and ₹10.70 lakh in profit.
- Smartphone ranked second in delivered sales.
- Laptop and Smartphone together contributed a substantial share of total revenue and profit.

### Geographical Performance
- Maharashtra ranked first in delivered sales, generating approximately ₹42.81 lakh.
- Nashik was the highest-performing city, with approximately ₹25.08 lakh in delivered sales.

### Order Status and Returns
- 319 orders were delivered.
- 93 orders were returned.
- 88 orders were cancelled.
- Returned orders generated a total loss of approximately ₹6.96 lakh.
- All negative-profit records belonged to returned orders.

### Discount Analysis
- Delivered orders with discounts between 1% and 10% had an 18.67% profit margin.
- Delivered orders without discounts had a 16.06% profit margin.
- No delivered orders appeared in the higher discount ranges in this analysis.

These results show an association in this dataset, not proof that discounts caused higher profitability.

## 4. Data Quality Limitations

- Customer IDs have inconsistent customer names and city values across multiple records.
- One product, Laptop, appears under both Electronics and Accessories.
- Two delivered records have an unknown city value.
- Customer-level analysis was excluded because customer identity information was not sufficiently reliable.

## 5. Business Recommendations

1. **Protect the Electronics category:** It is the largest contributor to sales and profit.
2. **Investigate returns:** Returned orders account for substantial losses and should be examined to identify the underlying reasons.
3. **Study regional performance:** Maharashtra and Nashik are strong markets in this dataset.
4. **Review product categorization:** Correct inconsistent product-category assignments before making product-level decisions.
5. **Monitor discounts:** Compare profitability across discount levels as more reliable data becomes available.

## 6. Technical Skills Demonstrated

- SQL data exploration and quality checks
- Filtering, aggregation, and grouping
- Conditional logic using CASE
- Common Table Expressions (CTEs)
- Window functions and DENSE_RANK()
- Running totals
- Business-oriented data analysis

## 7. Conclusion

The analysis identifies Electronics as the dominant revenue category, Laptop as the leading product, and Maharashtra as the strongest state market. Returns are a major source of losses. Improving return management and data consistency should be priorities for better business reporting.
