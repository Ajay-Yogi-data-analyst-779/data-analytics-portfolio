# Excel MIS Reporting — Superstore

## Objective

Create a monthly MIS report from the repository's Superstore transaction dataset. The report is intended for managers who need a quick view of sales, profit, orders, regions and product categories.

## Source data

Use [SuperStore_Sales_Dataset.csv](../../Power-BI-Projects/Sales-Analytics/SuperStore_Sales_Dataset.csv). Keep an untouched copy of the source file and perform cleaning in a separate worksheet.

## Suggested workbook structure

1. **Raw_Data** — imported source data; do not edit manually.
2. **Clean_Data** — corrected data types, validated dates and checked blanks.
3. **KPI_Summary** — sales, profit, quantity, distinct orders and customers.
4. **Monthly_MIS** — month-wise sales and profit.
5. **Region_Analysis** — region-wise sales, profit and orders.
6. **Category_Analysis** — category and sub-category performance.
7. **Dashboard** — KPI cards, trend chart and comparison charts.

## Useful Excel formulas

Assume the cleaned data is formatted as an Excel Table named `SalesData`.

**Total sales**
`=SUM(SalesData[Sales])`

**Total profit**
`=SUM(SalesData[Profit])`

**Total orders (Excel 365)**
`=COUNTA(UNIQUE(SalesData[Order ID]))`

**Total customers (Excel 365)**
`=COUNTA(UNIQUE(SalesData[Customer ID]))`

**Sales for a selected region**
`=SUMIFS(SalesData[Sales],SalesData[Region],A2)`

**Profit for a selected category**
`=SUMIFS(SalesData[Profit],SalesData[Category],A2)`

**Monthly sales**
Use a month-start date in A2 and calculate the next month boundary:
`=SUMIFS(SalesData[Sales],SalesData[Order Date],">="&A2,SalesData[Order Date],"<"&EDATE(A2,1))`

## Recommended PivotTables

- Rows: Region | Values: Sum of Sales, Sum of Profit
- Rows: Category and Sub-Category | Values: Sum of Sales, Sum of Profit
- Rows: Order Date grouped by Month and Year | Values: Sum of Sales, Sum of Profit
- Rows: Segment | Values: Distinct Count of Order ID (Data Model) and Sum of Sales

## Dashboard design

- KPI cards: Total Sales, Total Profit, Total Orders, Total Customers
- Line chart: monthly sales and profit
- Bar chart: sales and profit by region
- Bar chart: profit by sub-category
- Slicers: Region, Segment, Category and Order Date

## Validation checklist

- Confirm Order Date is a real Excel date, not text.
- Confirm Sales, Profit and Quantity are numeric.
- Check blank or invalid values before reporting.
- Compare PivotTable totals with the source data totals.
- Refresh all PivotTables after replacing the source data.

## Deliverable status

This repository currently provides the project specification and formula guide. Add the completed Excel workbook and screenshots after building and validating the report in Excel.
