# SQL Analysis Notes – E-Commerce Sales Analysis

## 1. Database Overview

| Attribute | Details |
|---|---|
| Database | superstore_sales |
| Table | samplesuperstore |
| Total Records | 9,994 |
| Total Columns | 13 |
| Database | MySQL |

## 2. Data Validation

Performed data quality checks to verify dataset reliability:

- Total record count verification.
- Duplicate record identification.
- NULL value validation.
- Numeric data validation using MIN() and MAX().
- Overall KPI calculations.

## 3. SQL Techniques Used

- SELECT, WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate Functions (SUM, COUNT, AVG, MIN, MAX)
- CASE WHEN
- Conditional Aggregation
- ROUND() and NULLIF()
- Profit Margin Calculations

## 4. Business Analysis

Eight business questions were investigated:

1. Product Profitability Analysis
2. Discount Impact on Sales and Profit
3. Region and Customer Segment Contribution
4. Shipping Mode Performance
5. Loss-Making Sub-Categories vs. Discount
6. Loss-Making Regions and States
7. Quantity vs. Discount and Profit
8. Discount Policy Comparison

## 5. Key Metrics Calculated

- Total Sales
- Total Profit
- Total Records
- Overall Profit Margin
- Average Discount

## 6. Outcome

Used MySQL to validate sales data, calculate business KPIs, investigate profitability patterns, and answer important e-commerce business questions through structured SQL analysis.
