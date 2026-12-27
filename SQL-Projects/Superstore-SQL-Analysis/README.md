# SQL Business Analysis Project

This folder contains practical SQL analysis queries for the Superstore retail dataset already included in the Power BI project.

## Database setup

1. Create a database named `AnalyticsPortfolio`.
2. Import `Power-BI-Projects/Sales-Analytics/SuperStore_Sales_Dataset.csv` into a table named `dbo.Superstore`.
3. Use the column names from the CSV header. The first source column has an irregular header, so the queries below intentionally do not depend on it.
4. Run the queries in `superstore_analysis.sql`.

> The source CSV contains date values formatted as `dd-mm-yyyy`. The queries use SQL Server's style code 105 to convert them safely.

## Analysis included

- KPI summary: sales, profit, quantity, orders and customers
- Regional performance
- Monthly sales and profit trends
- Category and sub-category performance
- Loss-making products
- Customer sales ranking
- Shipping mode analysis

## Skills demonstrated

SELECT, WHERE, GROUP BY, ORDER BY, aggregate functions, CASE, CTEs, TRY_CONVERT, window functions and ranking.

## Data notes

The source file includes fields such as Order ID, Order Date, Ship Date, Segment, Region, Category, Sub-Category, Sales, Quantity, Profit and Payment Mode. Confirm imported column names and numeric data types before running the queries.
