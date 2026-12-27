/*
  Project: Superstore Business Analysis
  Database: SQL Server
  Expected table: dbo.Superstore

  Import the repository CSV into dbo.Superstore first.
  Source dates are stored as dd-mm-yyyy text; TRY_CONVERT style 105 is used.
  Adjust table/column names if your import wizard changes them.
*/

-- 1. Overall business KPIs
SELECT
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit,
    SUM(TRY_CONVERT(int, Quantity)) AS total_quantity,
    COUNT(DISTINCT [Order ID]) AS total_orders,
    COUNT(DISTINCT [Customer ID]) AS total_customers
FROM dbo.Superstore;

-- 2. Regional performance
SELECT
    Region,
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit,
    COUNT(DISTINCT [Order ID]) AS total_orders
FROM dbo.Superstore
GROUP BY Region
ORDER BY total_profit DESC;

-- 3. Monthly sales and profit trend
WITH cleaned AS (
    SELECT
        TRY_CONVERT(date, [Order Date], 105) AS order_date,
        TRY_CONVERT(decimal(18,2), Sales) AS sales,
        TRY_CONVERT(decimal(18,2), Profit) AS profit
    FROM dbo.Superstore
)
SELECT
    YEAR(order_date) AS sales_year,
    MONTH(order_date) AS sales_month,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM cleaned
WHERE order_date IS NOT NULL
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY sales_year, sales_month;

-- 4. Category and sub-category profitability
SELECT
    Category,
    [Sub-Category],
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit
FROM dbo.Superstore
GROUP BY Category, [Sub-Category]
ORDER BY total_profit DESC;

-- 5. Identify loss-making sub-categories
SELECT
    Category,
    [Sub-Category],
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit
FROM dbo.Superstore
GROUP BY Category, [Sub-Category]
HAVING SUM(TRY_CONVERT(decimal(18,2), Profit)) < 0
ORDER BY total_profit ASC;

-- 6. Top 10 customers by sales
SELECT TOP (10)
    [Customer ID],
    [Customer Name],
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit
FROM dbo.Superstore
GROUP BY [Customer ID], [Customer Name]
ORDER BY total_sales DESC;

-- 7. Shipping mode performance
SELECT
    [Ship Mode],
    COUNT(DISTINCT [Order ID]) AS total_orders,
    SUM(TRY_CONVERT(decimal(18,2), Sales)) AS total_sales,
    AVG(TRY_CONVERT(decimal(18,2), Sales)) AS average_line_sales
FROM dbo.Superstore
GROUP BY [Ship Mode]
ORDER BY total_orders DESC;

-- 8. Rank regions by profit
WITH regional_profit AS (
    SELECT
        Region,
        SUM(TRY_CONVERT(decimal(18,2), Profit)) AS total_profit
    FROM dbo.Superstore
    GROUP BY Region
)
SELECT
    Region,
    total_profit,
    DENSE_RANK() OVER (ORDER BY total_profit DESC) AS profit_rank
FROM regional_profit
ORDER BY profit_rank;
