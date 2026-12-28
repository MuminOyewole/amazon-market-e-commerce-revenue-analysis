<div align="center">

# Amazon Market E-commerce Revenue Analysis

### E-commerce revenue and product performance analysis with MySQL, Power Query and an interactive Excel dashboard

![MySQL](https://img.shields.io/badge/MySQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Microsoft Excel](https://img.shields.io/badge/Microsoft%20Excel-217346?style=for-the-badge&logo=microsoft-excel&logoColor=white)
![Power Query](https://img.shields.io/badge/Power%20Query-742774?style=for-the-badge)
![Data Analytics Portfolio](https://img.shields.io/badge/Data%20Analytics-Portfolio-20A39E?style=for-the-badge)

**Amazon Market | E-commerce revenue and product performance**

</div>

This project documents an e-commerce analytics workflow that moves data from MySQL into Microsoft Excel through ODBC, applies preparation steps in Power Query, summarises the data with PivotTables and measures, and presents the results in an interactive dashboard.

The README follows the dashboard-first structure of the [Fortemart E-commerce Analysis example](https://github.com/AyoolaOnilude/Fortemart-Ecommerce-Analysis). This repository uses only the Amazon dashboard image for visual presentation.

The workflow is documented in [“From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories”](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08).

## Table of Contents

- [Project Overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Data Cleaning](#data-cleaning)
- [Analysis](#analysis)
- [Pivot Tables](#pivot-tables)
- [Dashboard](#dashboard)
- [Key Insights](#key-insights)
- [Recommendations](#recommendations)
- [Tools Used](#tools-used)
- [Conclusion](#conclusion)

## Project Overview

![01 Project Overview](https://img.shields.io/badge/01-Project%20Overview-1F6FEB?style=for-the-badge)

The Amazon Market E-commerce Revenue Analysis project examines sales and product-performance information through a connected MySQL-to-Excel workflow. The final dashboard is designed to help a user review headline KPIs, monthly revenue, order-status performance, product revenue and category pricing from one interactive view.

The repository includes the Excel companion workbook, reusable SQL quality-check patterns, and the dashboard screenshot used in this portfolio presentation.

**Project documentation:** [Read the full Medium write-up](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)

## Objectives

![02 Objectives](https://img.shields.io/badge/02-Objectives-1F6FEB?style=for-the-badge)

- Review data quality before analysis.
- Check duplicate records and missing values in MySQL.
- Connect MySQL to Excel through ODBC.
- Import the relevant e-commerce tables into Excel.
- Standardise the imported data in Power Query.
- Create summaries with PivotTables and measures.
- Present revenue, order, product and category information through an interactive dashboard.

## Dataset

![03 Dataset](https://img.shields.io/badge/03-Dataset-1F6FEB?style=for-the-badge)

The documented workflow uses an `ecommerce` database connected to Excel through ODBC. The visible project materials identify the following tables in the source connection:

| Table | Role in the workflow |
| --- | --- |
| `categories` | Category information and average-price analysis. |
| `customers` | Customer records used in the connected model. |
| `orders` | Order dates, amounts, quantities, discounts and order status. |
| `payments` | Payment records in the imported database model. |
| `products` | Product names, categories, prices, stock quantities and ratings. |

The source article does not publish the complete source file, database schema or full query results. The KPI values and category or product values described in this README are taken from the visible Amazon dashboard and analysis screenshots.

The companion workbook is available here: [`Amazon_Market_Ecommerce_Revenue_Analysis.xlsx`](Amazon_Market_Ecommerce_Revenue_Analysis.xlsx).

## Data Cleaning

![04 Data Cleaning](https://img.shields.io/badge/04-Data%20Cleaning-1F6FEB?style=for-the-badge)

The documented workflow prepares the data before it is used in the dashboard:

1. Review the source tables in MySQL.
2. Check for duplicate records and `NULL` values.
3. Connect the `ecommerce` database to Excel through ODBC.
4. Import the required tables into Excel.
5. Inspect and standardise fields in Power Query.
6. Assign appropriate data types.
7. Create the calculated `net_revenue` field as `total_amount - discount_amount`.
8. Use the prepared tables for PivotTables, measures and dashboard visuals.

Reusable SQL patterns for duplicate and `NULL` checks are available in [`sql/data_quality_checks.sql`](sql/data_quality_checks.sql). The patterns use placeholders because the source article does not publish the original schema or exact SQL statements.

## Analysis

![05 Analysis](https://img.shields.io/badge/05-Analysis-1F6FEB?style=for-the-badge)

The analysis layer summarises the prepared tables across four dashboard questions:

1. **Revenue performance:** What are the total revenue, units sold, total orders and average order value?
2. **Monthly movement:** How does revenue change across the displayed months?
3. **Order status:** How is revenue distributed between High orders, Medium orders and Low orders?
4. **Product and category performance:** Which products generate the most revenue, and which categories have the highest average price?

The dashboard uses KPIs, PivotTables, charts and slicers to make these comparisons accessible without editing the underlying tables.

## Pivot Tables

![06 Pivot Tables](https://img.shields.io/badge/06-Pivot%20Tables-1F6FEB?style=for-the-badge)

The Excel analysis layer supports the dashboard with summaries for:

- Revenue by month.
- Revenue by order status.
- Top five categories by average price.
- Top ten products by revenue.
- Total revenue, total units sold, total orders and average order value.

The PivotTables provide the grouped values that feed the dashboard cards and charts.

## Dashboard

![07 Dashboard](https://img.shields.io/badge/07-Dashboard-1F6FEB?style=for-the-badge)

The dashboard places four headline KPIs above supporting visualisations:

- Total revenue.
- Total units sold.
- Total orders.
- Average order value.

It also includes:

- Revenue by month.
- Revenue by order status.
- Top ten products by revenue.
- Top five categories by average price.

The `order_status` and `order_date (Year)` slicers filter the dashboard. The dashboard also includes navigation buttons for the `Overview` and `Analysis` views.

![Amazon Market e-commerce Excel dashboard showing revenue KPIs, monthly revenue, order status, top products and category average prices](Images/figure-6-excel-dashboard.png)

*Amazon Market E-commerce Revenue Analysis dashboard supplied with this project.*

## Key Insights

![08 Key Insights](https://img.shields.io/badge/08-Key%20Insights-1F6FEB?style=for-the-badge)

### Revenue and order value

The dashboard displays the following headline measures:

| Measure | Dashboard value |
| --- | ---: |
| Total revenue | $736,400.29 |
| Total units sold | 29,783.00 |
| Total orders | 600 |
| Average order value | $1,227 |

These values are transcribed from the visible dashboard KPI cards.

### Order status

The revenue-by-order-status chart shows three dashboard categories:

- High orders: 60%.
- Medium orders: 27%.
- Low orders: 12%.

The displayed percentages are rounded dashboard labels.

### Category pricing

The dashboard compares the top five categories by average price. The visible values are:

| Category | Average price |
| --- | ---: |
| Software | $1,938 |
| Accessories Furniture | $1,327 |
| Electronics Software | $1,169 |
| Home Beauty | $440 |
| Grocery Health | $168 |

### Product revenue

The top-products chart ranks products by revenue. Appliance is the leading product in the visible dashboard, followed by Cosmetic and Gear. The chart also displays revenue bars for Software, Jewelry, Widget, Product, Stationery, Accessory and Hardware.

### Monthly revenue

The monthly chart provides a year-level view of revenue movement from January through December. The `order_date (Year)` slicer allows the dashboard user to change the year shown in the dashboard.

## Recommendations

![09 Recommendations](https://img.shields.io/badge/09-Recommendations-1F6FEB?style=for-the-badge)

1. **Use the order-status split for monitoring.** Keep High, Medium and Low order groups visible when reviewing revenue performance.
2. **Review discount impact through net revenue.** Use the calculated `net_revenue` field alongside total amount so discounts are considered in the performance view.
3. **Plan around monthly movement.** Use the month chart and year slicer to compare revenue patterns across periods.
4. **Prioritise high-value categories and products.** Use the average-price and product-revenue charts to guide merchandising and product review.
5. **Extend the dashboard model over time.** Add cost data if the business needs accounting profit rather than revenue and post-discount revenue measures.

These recommendations describe how to use the dashboard information. They do not add results that are not visible in the project materials.

## Tools Used

![10 Tools Used](https://img.shields.io/badge/10-Tools%20Used-1F6FEB?style=for-the-badge)

- **MySQL and MySQL Workbench** — database preparation and quality checks.
- **ODBC** — connection between MySQL and Excel.
- **Microsoft Excel** — analysis workbook and dashboard.
- **Power Query** — data preparation, profiling and type assignment.
- **PivotTables and measures** — grouped summaries and calculations.
- **Charts and slicers** — dashboard visualisation and filtering.
- **GitHub** — versioned portfolio documentation.

## Conclusion

![11 Conclusion](https://img.shields.io/badge/11-Conclusion-1F6FEB?style=for-the-badge)

The project presents a complete MySQL-to-Excel e-commerce analysis workflow through one dashboard. The dashboard brings together revenue KPIs, monthly movement, order-status distribution, product revenue and category pricing in a filterable view.

The main portfolio output is the dashboard itself: a clear presentation layer built from prepared tables, PivotTables, measures and slicers.

## Source and Repository Contents

- Article: [From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories — Medium](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08).
- Workbook: [`Amazon_Market_Ecommerce_Revenue_Analysis.xlsx`](Amazon_Market_Ecommerce_Revenue_Analysis.xlsx).
- SQL patterns: [`sql/data_quality_checks.sql`](sql/data_quality_checks.sql).
- Dashboard image: [`Images/figure-6-excel-dashboard.png`](Images/figure-6-excel-dashboard.png).
