# E-Commerce SQL Data Analysis

## Project Overview

This project focuses on analyzing an E-Commerce
dataset using PostgreSQL and SQL queries.

The main objective is to extract meaningful business
insights related to sales performance, customer
behaviour, product performance, payment methods
and order status.

## Dataset Information

- Total Records: 1,200
- Total Columns: 14
- Unique Customers: 1,189
- Date Range: January 2023 - June 2025
- Missing Values: 309 in CouponCode
- Duplicate Records: 0

### Dataset Columns

- OrderID
- Date
- CustomerID
- Product
- Quantity
- UnitPrice
- ShippingAddress
- PaymentMethod
- OrderStatus
- TrackingNumber
- ItemsInCart
- CouponCode
- ReferralSource
- TotalPrice

## Tools and Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- Python
- Pandas
- Microsoft Excel

## SQL Concepts Implemented

1. SELECT and DISTINCT
2. WHERE and filtering conditions
3. AND, OR and IN operators
4. ORDER BY and LIMIT
5. COUNT, SUM, AVG, MIN and MAX
6. GROUP BY
7. HAVING
8. Date and time analysis
9. Common Table Expressions (CTEs)
10. Window Functions
11. Data Quality Checks

## Business Questions

The project answers the following questions:

1. How many orders were placed?
2. How many unique customers are there?
3. Which product generates the highest order value?
4. Which product receives the most orders?
5. What is the average order value?
6. Which payment method is most popular?
7. Which referral source generates the highest order value?
8. What is the cancellation percentage?
9. What is the return percentage?
10. What is the delivered order value?
11. Who are the top 10 customers by spending?
12. How do orders perform across different years?

## Key Business Insights

After analyzing the dataset, the following
insights were identified:

### 1. Overall Order Analysis

- Total Orders: 1,200
- Unique Customers: 1,189
- Total Recorded Order Value: 1,264,761.96
- Average Order Value: 1,053.97

### 2. Product Performance

- Chair generated the highest total order value
  of 195,620.11.
- Printer received the highest number of orders
  with 181 orders.
- Laptop had the highest average order value
  of approximately 1,110.56.

### 3. Payment Analysis

- Online payment was the most frequently used
  payment method.
- It accounted for 258 orders.

### 4. Marketing Analysis

- Instagram generated the highest recorded
  order value of 275,285.45.
- Email was the second-highest referral source
  with 261,808.55.

### 5. Order Status Analysis

- Cancelled Orders: 250 (20.83%)
- Returned Orders: 247 (20.58%)
- Pending Orders: 237
- Shipped Orders: 235
- Delivered Orders: 231

### 6. Delivery Analysis

- Delivered Order Value: 242,600.32

### 7. Yearly Analysis

- 2023 recorded the highest order value:
  552,643.24.
- 2024 recorded an order value of 480,235.87.
- 2025 recorded an order value of 231,882.85.

Note: The 2025 dataset covers only January
to June, so yearly comparisons are not for
equal time periods.

## Data Quality Checks

The following checks were performed:

- Checked duplicate OrderIDs.
- Checked missing values.
- Verified total price calculations.
- Checked invalid quantities.

Findings:

- No duplicate records were found.
- CouponCode contains 309 missing values.
- No mismatches were found between Quantity
  multiplied by UnitPrice and TotalPrice.
- No invalid quantities were found.

## Conclusion

This project demonstrates the practical use
of SQL for analyzing E-Commerce data.

The analysis helped identify product performance,
customer purchasing patterns, popular payment
methods, marketing sources and order statuses.

It also demonstrated how SQL aggregation,
filtering, grouping, CTEs and window functions
can be used to solve real-world business problems.

## Project Structure

E-Commerce-SQL-Data-Analysis/

- README.md
- ecommerce_analysis.sql
- convert_dataset.py
- requirements.txt
- dataset/
  - ecommerce_orders.csv

