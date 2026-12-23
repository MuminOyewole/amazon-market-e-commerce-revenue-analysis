# Amazon Market E-commerce Revenue Analysis

[![Project type](https://img.shields.io/badge/project-data%20analytics-2563EB?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)
[![Workflow](https://img.shields.io/badge/workflow-MySQL%20%E2%86%92%20ODBC%20%E2%86%92%20Excel-0F766E?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)
[![Documentation](https://img.shields.io/badge/source-Medium%20article-EA580C?style=for-the-badge)](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)
[![Repository status](https://img.shields.io/badge/status-portfolio%20documentation-7C3AED?style=for-the-badge)](https://github.com/MuminOyewole/amazon-market-e-commerce-revenue-analysis)

A portfolio repository documenting a MySQL-to-Excel data analytics workflow. The project follows the process described in [“From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories”](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08): database quality checks, ODBC connectivity, Excel cleaning and standardisation, PivotTables, measures, and an interactive dashboard.

**Original article:** [Read the full Medium write-up](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)

> **Scope note:** The source article documents the workflow and dashboard components, but it does not publish the underlying dataset, database schema, exact SQL statements, numerical findings, or the original dashboard workbook. This repository keeps those boundaries intact. It includes reusable SQL patterns, a documentation companion workbook, and illustrations derived from the documented process without fabricating results.

## Original project screenshots

The screenshots below are the original visuals embedded in the project write-up. They are included from the article source for portfolio reference; the captions and context can be verified in the original Medium article.

### Figure 1 — MySQL data-quality checks

![Figure 1a — MySQL duplicate-record check](Images/figure-1a-mysql-duplicate-check.png)

![Figure 1b — MySQL NULL-value check](Images/figure-1b-mysql-null-check.png)

### Figure 2 — Importing data into Excel via ODBC

![Figure 2 — Importing data into Excel via ODBC](Images/figure-2-odbc-import.png)

## Table of contents

- [Project overview](#project-overview)
- [Objectives](#objectives)
- [Dataset](#dataset)
- [Original project screenshots](#original-project-screenshots)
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

### Figure 3 — Data cleaning and standardisation in Power Query

![Figure 3 — Data cleaning and standardisation in Power Query](Images/figure-3-power-query-cleaning.png)

### Figure 4 — Excel analysis worksheet

![Figure 4 — Excel analysis worksheet](Images/figure-4-excel-analysis.png)

### Figure 5 — PivotTables, KPIs and analysis calculations

![Figure 5 — PivotTables, KPIs and analysis calculations](Images/figure-5-pivottables-and-kpis.png)

### Figure 6 — Interactive Excel dashboard

![Figure 6 — Interactive Excel dashboard](Images/figure-6-excel-dashboard.png)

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

No numerical revenue insights, rankings, trends, or performance values are stated in the article, so none are added here.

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

The original article and the source for the screenshots in `Images/` is:

- [From Database to Dashboard: My Journey Connecting MySQL to Excel and Building Interactive Data Stories — Medium](https://medium.com/@mutalibmumin870/from-database-to-dashboard-my-journey-connecting-mysql-to-excel-and-building-interactive-data-bab4684b9b08)

The article is authored by [Mutalibmumin](https://medium.com/@mutalibmumin870).
