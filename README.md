# Amazon Market E-commerce Revenue Analysis

[![Project type](https://img.shields.io/badge/project-data%20analytics-2563EB?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)
[![Workflow](https://img.shields.io/badge/workflow-MySQL%20%E2%86%92%20ODBC%20%E2%86%92%20Excel-0F766E?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)
[![Documentation](https://img.shields.io/badge/source-Medium%20article-EA580C?style=for-the-badge)](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)
[![Repository status](https://img.shields.io/badge/status-portfolio%20documentation-7C3AED?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)

A portfolio repository documenting a MySQL-to-Excel data analytics workflow. The project follows the process described in [“From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories”](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08): database quality checks, ODBC connectivity, Excel cleaning and standardisation, PivotTables, measures, and an interactive dashboard.

**Original article:** [Read the full Medium write-up](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)

> **Scope note:** The source article documents the workflow and dashboard components, but it does not publish the underlying dataset, database schema, exact SQL statements, or the original dashboard workbook. This repository keeps those boundaries intact. The KPI values described below are transcribed from the visible project screenshots; no additional numerical results are fabricated.

## Screenshots and figure guide

The images below are project evidence, not decorative screenshots. Each figure shows a different stage of the documented Amazon market e-commerce revenue workflow. Read the short explanation before opening the image to understand the task being performed, the fields or controls visible, and how the step supports the next stage.

### Figure 1a — MySQL duplicate-record check

![Figure 1a — MySQL duplicate-record check](Images/figure-1a-mysql-duplicate-check.png)

**What the image shows:** A MySQL query groups rows from the `orders` table by `id`, counts the grouped records as `duplicate_count`, and keeps only groups where the count is greater than one.

**Why this step matters:** Duplicate orders can inflate revenue, order counts, and product summaries. The result grid shown in the screenshot is empty, alongside the project note that no duplicates were found in the `orders` table. This check is performed before the data moves into Excel.

### Figure 1b — MySQL NULL-value check and replacement

![Figure 1b — MySQL NULL-value check](Images/figure-1b-mysql-null-check.png)

**What the image shows:** The `customers` table is reviewed for missing city values. The visible SQL replaces `NULL` city entries with the label `unknown`, and the result grid displays customer records with fields such as `id`, `full_name`, `email`, `registration_date`, and `city`.

**Why this step matters:** Replacing missing categorical values with an explicit label keeps the field usable in later grouping, filtering, and dashboard analysis. It also makes the cleaning decision visible instead of leaving blanks that could be misread as a separate category.

### Figure 2 — Selecting MySQL tables through ODBC

![Figure 2 — Importing data into Excel via ODBC](Images/figure-2-odbc-import.png)

**What the image shows:** Excel’s Navigator is connected to the `ecommerce` database through an ODBC connection. The available tables include `categories`, `customers`, `orders`, `payments`, and `products`; the `products` table is selected and previewed with fields such as `id`, `product_name`, `category_id`, `price`, `stock_quantity`, `rating`, and `categories`.

**Why this step matters:** ODBC is the bridge between the MySQL source and the Excel analysis layer. Selecting the required tables keeps the downstream workbook connected to the database structure rather than relying on manual copy-and-paste.

### Figure 3 — Profiling and cleaning orders in Power Query

![Figure 3 — Data cleaning and standardisation in Power Query](Images/figure-3-power-query-cleaning.png)

**What the image shows:** Power Query is working with the `orders` table. Column-quality indicators show valid, error, and empty percentages for fields such as `order_id`, `customer_id`, `order_date`, `total_amount`, `quantity`, and `discount_amount`. The applied steps include source navigation, changed types, renamed or removed columns, and an added custom column. The formula bar shows `net_revenue` calculated as `total_amount - discount_amount`.

**Why this step matters:** This is where the imported data becomes analysis-ready. Type changes support reliable calculations, column cleanup reduces confusion, and `net_revenue` creates a direct measure for evaluating revenue after discounts.

### Figure 4 — Prepared Excel analysis table

![Figure 4 — Excel analysis worksheet](Images/figure-4-excel-analysis.png)

**What the image shows:** The cleaned `orders` table is loaded into Excel with fields including `order_id`, `customer_id`, `order_date`, `total_amount`, `quantity`, `discount_amount`, `order_status`, and `net_revenue`. The visible rows show how order status labels such as `High orders`, `Medium orders`, and `Low orders` sit alongside the calculated revenue field.

**Why this step matters:** This worksheet is the prepared analytical layer. It gives PivotTables and dashboard measures a consistent table with standardised fields and a calculated net-revenue value.

### Figure 5 — KPIs, monthly revenue, order status, and product summaries

![Figure 5 — PivotTables, KPIs and analysis calculations](Images/figure-5-pivottables-and-kpis.png)

**What the image shows:** The Excel analysis sheet presents four headline KPIs: total revenue of `$736,400.29`, `29,783.00` units sold, `600` total orders, and an average order value of `$1,227`. It also includes a monthly revenue PivotTable, revenue by order status, and a top-products summary.

**Why this step matters:** PivotTables convert row-level transactions into decision-ready summaries. The KPI row provides a fast performance view, while the supporting tables explain how revenue is distributed across months, order-status groups, and products.

### Figure 6 — Interactive Excel dashboard

![Figure 6 — Interactive Excel dashboard](Images/figure-6-excel-dashboard.png)

**What the image shows:** The dashboard brings the project into one view. Its controls include `order_status`, `order_date (Year)`, and buttons for `High orders`, `Low orders`, `Medium orders`, and years `2021`, `2022`, and `2023`. The dashboard displays total revenue, total units sold, total orders, average order value, revenue by month, top products by revenue, revenue by order status, and the top five categories by average price.

**Why this step matters:** The dashboard is the presentation layer of the workflow. KPIs answer the first-level performance questions, charts show comparisons and movement, and slicers let a user change the view without editing the underlying tables.

## Table of contents

- [Project overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Screenshots and figure guide](#screenshots-and-figure-guide)
- [SQL checks for duplicates and NULLs](#sql-checks-for-duplicates-and-nulls)
- [Data cleaning](#data-cleaning)
- [Analysis](#analysis)
- [PivotTables](#pivottables)
- [Dashboard](#dashboard)
- [Key insights](#key-insights)
- [Recommendations](#recommendations)
- [Tools used](#tools-used)
- [Repository structure](#repository-structure)
- [Conclusion](#conclusion)
- [Source](#source)

## Project overview

The project demonstrates how data can move from a relational database into an Excel analysis environment. The documented workflow starts with preparing and checking data in MySQL. It then uses ODBC to connect MySQL to Microsoft Excel, imports relevant tables, applies further cleaning and standardisation, and builds an interactive dashboard.

The work was completed as part of a data analytics class session. Its focus is the end-to-end analytical process rather than a single query or chart.

## Objectives

The documented objectives of the workflow are to:

- Check data quality before analysis.
- Identify duplicate records and missing values in MySQL.
- Connect MySQL and Excel through ODBC.
- Import relevant database tables into Excel.
- Standardise inconsistencies in the imported data.
- Explore data with PivotTables and measures.
- Present the analysis through KPIs, charts and slicers.

## Dataset

The article refers to database tables imported from MySQL into Excel, but it does not publish the table names, field names, row counts, date range, or underlying data file. For that reason, this repository does not claim a specific dataset size, schema, revenue total, or business result.

The companion workbook, [`Amazon_Market_Ecommerce_Revenue_Analysis.xlsx`](./Amazon_Market_Ecommerce_Revenue_Analysis.xlsx), records the documented workflow and includes a source-and-scope sheet. It is not a replacement for the original source data or the original analytical workbook.

## SQL checks for duplicates and NULLs

The database preparation stage used SQL checks for duplicate records and `NULL` values in relevant columns. Duplicate records can distort calculations. Missing values can reduce the completeness of analysis.

The repository includes reusable patterns in [`sql/data_quality_checks.sql`](./sql/data_quality_checks.sql). Because the article does not publish the original schema or query text, the patterns use placeholders such as `<table_name>` and `<column_name>`. Replace these placeholders with the names from the working database before execution.

The documented checks cover:

1. Grouping records by selected columns and flagging combinations with more than one occurrence.
2. Counting `NULL` values in a selected column.
3. Extending the `NULL` check across several relevant columns.

## Data cleaning

Data cleaning continued after the MySQL checks. Once the tables were imported into Excel, the workflow examined the data for inconsistencies and standardised entries so that similar information was represented uniformly.

The documented cleaning sequence was:

1. Review data quality in MySQL.
2. Establish the ODBC connection.
3. Import the relevant tables into Excel.
4. Inspect the imported data.
5. Standardise inconsistent formats and entries.
6. Load and view the prepared tables for analysis.

## Analysis

The analysis stage used the cleaned and standardised tables to understand the available fields and explore the information from different perspectives. The article describes PivotTables and measures as the main Excel techniques used to summarise data and support calculations.

The repository does not add analytical figures or findings that are not present in the source documentation.

## PivotTables

PivotTables were used to summarise, organise and explore the data. The documented workflow used them to group information, compare values, identify patterns and produce summaries without writing lengthy formulas for every calculation.

Measures were also introduced to support calculations. The article describes measures as defined expressions that generate numerical results for analytical activities.

## Dashboard

The final stage transformed the analysis into an interactive Excel dashboard. The documented dashboard combined three component types:

- **KPIs:** Highlight important performance measures and provide a quick overview.
- **Charts and visualisations:** Make trends, comparisons and patterns easier to interpret.
- **Slicers:** Let users filter the dashboard and explore different aspects of the data without manually changing the underlying tables.


## Key insights

The source documentation records these process-level lessons:

- Data quality checks should happen before analysis.
- SQL can identify duplicate records and missing values.
- ODBC can connect MySQL and Excel within one workflow.
- Imported data may need additional cleaning and standardisation.
- PivotTables support exploration and summarisation.
- Measures support defined calculations.
- KPIs, charts and slicers help present analysis in an interactive format.
- Clear presentation helps readers interpret analytical work and use it for decision-making.

No additional revenue insights, rankings, trends, or performance values are inferred beyond what is visibly shown in the project screenshots.

## Recommendations

Based on the documented workflow, the next practical steps for a reproducible implementation are:

- Keep the database quality checks as an explicit stage before analysis.
- Record the table and column names used when adapting the SQL templates.
- Keep cleaning and standardisation steps traceable after import.
- Define measures before using them in PivotTables or dashboard KPIs.
- Use slicers and clear chart labels so dashboard users can filter and interpret views.
- Preserve a source-and-scope note when publishing a portfolio version of the work.

These recommendations describe how to apply the documented process. They are not claims about undocumented business results.

## Tools used

- **MySQL:** Database preparation and SQL quality checks.
- **ODBC:** Connectivity layer between MySQL and Excel.
- **Microsoft Excel:** Table import, cleaning, standardisation, PivotTables, measures and dashboard development.
- **PivotTables:** Data summarisation and exploration.
- **KPIs, charts and slicers:** Dashboard presentation and interaction.
- **GitHub:** Versioned portfolio repository and documentation.

## Repository structure

```text
.
├── Amazon_Market_Ecommerce_Revenue_Analysis.xlsx
├── Images
│   ├── figure-1a-mysql-duplicate-check.png
│   ├── figure-1b-mysql-null-check.png
│   ├── figure-2-odbc-import.png
│   ├── figure-3-power-query-cleaning.png
│   ├── figure-4-excel-analysis.png
│   ├── figure-5-pivottables-and-kpis.png
│   └── figure-6-excel-dashboard.png
├── sql
│   ├── README.md
│   └── data_quality_checks.sql
└── README.md
```

## Conclusion

The project captures a complete analytical workflow: check and prepare data in MySQL, connect it to Excel with ODBC, clean and standardise the imported tables, explore them with PivotTables and measures, and communicate the result through an interactive dashboard.

The main lesson is that reliable analysis depends on the full process. Data quality, connectivity, preparation, analysis and presentation each contribute to a result that can be understood and used for informed decisions.

## Source


- [From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories — Medium](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)

The article is authored by [Mutalibmumin](https://medium.com/@mutalibmumin870).
