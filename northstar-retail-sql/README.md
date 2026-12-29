# NorthStar Retail SQL Project

SQL data cleaning and exploratory analysis for **Orobs's Data Analyst portfolio**.

This project uses MySQL 8.0 to clean a messy Canadian e-commerce orders extract, then explore where revenue is lost and which categories and provinces drive monthly net revenue.

## Business Question

Where is Canadian online retailer NorthStar Retail losing revenue to duplicate orders, messy labels, and product returns—and which categories and provinces drive the highest net revenue each month?

## Tools

- MySQL 8.0
- MySQL Workbench

## Dataset

Fictional Canadian e-commerce dataset loaded from [`sql/northstar_retail_setup.sql`](sql/northstar_retail_setup.sql).

| Detail | Value |
| --- | --- |
| Table | `orders_raw` |
| Rows | 53 |
| Period | 2024–2026 |
| Currency | CAD |
| Grain | One row = one order for one product; `order_amount` is the order total |

The raw extract includes duplicate `order_id` values, extra spaces, inconsistent province and category labels, blank or `NULL` fields, text dates, and incomplete quantity or amount values.

## Workflow

### Part 1 — Data Cleaning

File: [`sql/01_data_cleaning.sql`](sql/01_data_cleaning.sql)

1. **Prep** — Create a staging table from `orders_raw`.
2. **Step 1** — Remove duplicate orders with `ROW_NUMBER()` and a CTE.
3. **Step 2** — Standardize text and dates with `TRIM()` and `STR_TO_DATE()`.
4. **Step 3** — Handle `NULL` and blank values with a self-`JOIN`.
5. **Step 4** — Remove unusable rows and columns.

### Part 2 — Exploratory Data Analysis

File: [`sql/02_exploratory_data_analysis.sql`](sql/02_exploratory_data_analysis.sql)

1. **Task 1** — Gross vs. net revenue and return rate by category, using `CASE`.
2. **Task 2** — Gross vs. net revenue and return rate by province, using `CASE`.
3. **Task 3** — Monthly rolling total with `SUM() OVER`.
4. **Task 4** — Top 3 categories per year with `DENSE_RANK()`.
5. **Task 5** — High-return products and customers with `HAVING`.

## Project Status

**In Progress**

| File | Status | Notes |
| --- | --- | --- |
| [`sql/northstar_retail_setup.sql`](sql/northstar_retail_setup.sql) | Ready | Creates `northstar_retail` and loads `orders_raw`. |
| [`sql/01_data_cleaning.sql`](sql/01_data_cleaning.sql) | **In Progress** | Starter template. Comment headers for Prep and Steps 1–4 are ready for Orobs to add queries in MySQL Workbench. |
| [`sql/02_exploratory_data_analysis.sql`](sql/02_exploratory_data_analysis.sql) | **In Progress** | Starter template. Comment headers for EDA Tasks 1–5 are ready for Orobs to add queries in MySQL Workbench. |

## How to Run

1. Open **MySQL Workbench** and connect to a local **MySQL 8.0** server.
2. Open [`sql/northstar_retail_setup.sql`](sql/northstar_retail_setup.sql) and execute the full script. This creates the `northstar_retail` database and loads the 53-row `orders_raw` table. Running the file again resets the database.
3. Open [`sql/01_data_cleaning.sql`](sql/01_data_cleaning.sql), add and run your cleaning queries under each step, then repeat the same process with [`sql/02_exploratory_data_analysis.sql`](sql/02_exploratory_data_analysis.sql) after the cleaned table is ready.

## Repository Layout

```text
northstar-retail-sql/
├── README.md
└── sql/
    ├── northstar_retail_setup.sql
    ├── 01_data_cleaning.sql
    └── 02_exploratory_data_analysis.sql
```

[Back to portfolio](../README.md)
