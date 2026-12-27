# Excel MIS Reporting — Superstore

## Objective
A practical MIS dashboard built from the repository's Superstore sales dataset, covering sales, profit, order volume, monthly trends, regions, categories and payment modes.

## Source data
[Original SuperStore dataset](../../Power-BI-Projects/Sales-Analytics/SuperStore_Sales_Dataset.csv)

## Actual dataset results
The analysis was calculated from **5,901 transaction rows** covering January 2019 to December 2020.

| KPI | Result |
|---|---:|
| Total Sales | $1,565,804.32 |
| Total Profit | $175,262.11 |
| Profit Margin | 11.19% |
| Distinct Orders | 3,003 |
| Distinct Customers | 773 |
| Quantity Sold | 22,317 |

## Business insights
- West is the highest-sales region: **$522,441.05**; it also has the highest regional profit: **$67,859.96**.
- Technology is the most profitable category: **$90,458.25**.
- Furniture generated $451,508.65 sales but only $10,006.61 profit.
- Tables (-$11,091.64) and Supplies (-$1,654.28) are loss-making sub-categories.
- December 2020 is the highest-sales month: **$166,185.85**.

## Files
- [Actual dataset summary CSV](actual_dataset_summary.csv) — KPI, region, category, sub-category and payment-mode aggregates.
- [Original transaction dataset](../../Power-BI-Projects/Sales-Analytics/SuperStore_Sales_Dataset.csv).

## Workbook contents
The companion Excel workbook contains:
- Dashboard: KPI cards, monthly sales trend and region comparison charts.
- Monthly Trend: month-wise sales, profit and quantity.
- Region, Category, Subcategory and Payment Mode summaries.
- Read Me: source, metric definitions and refresh notes.

**Important:** the companion workbook uses actual dataset aggregates; it does not include all 5,901 raw transaction rows or a live connection. If the source CSV changes, rebuild the summary and workbook.

## Metric definitions
- Orders = distinct Order ID.
- Customers = distinct Customer ID.
- Profit Margin = Total Profit / Total Sales.
- Currency = USD, as the source is a US Superstore dataset.

## Excel formulas for extending the project
Assume the cleaned data is an Excel Table named `SalesData`.

```excel
=SUM(SalesData[Sales])
=SUM(SalesData[Profit])
=COUNTA(UNIQUE(SalesData[Order ID]))
=COUNTA(UNIQUE(SalesData[Customer ID]))
=SUMIFS(SalesData[Sales],SalesData[Region],A2)
=SUMIFS(SalesData[Profit],SalesData[Category],A2)
```

## Recommended next improvements
1. Import the raw transaction CSV into a separate Raw_Data sheet.
2. Add Power Query cleaning and refresh steps.
3. Add slicers for Region, Segment, Category and Order Date.
4. Validate PivotTable totals against source totals.
