# Superstore Sales Performance Dashboard

A sales analysis project built around the Superstore dataset. It includes a Power BI dashboard, a SQL analysis script, an Excel data profile, and a dashboard preview.

![Sales Performance Dashboard preview](dashboard-preview.png)

## Project files

| File | Purpose |
|---|---|
| `powerbi/Sales_Performance_Dashboard.pbix` | One-page Power BI report with 3 KPI cards, a line chart, and 3 bar charts |
| `sql/superstore_analysis.sql` | PostgreSQL queries for validation, KPIs, products, regional results, loss-making segments, discount levels, and year-over-year trends |
| `excel/Superstore_Profile.xlsx` | Nine-sheet Excel workbook covering the source data, profile, product and region analysis, profit leaks, yearly analysis, charts, and dashboard |
| `data/Superstore.csv/Superstore.csv` | Local source data (9,994 rows, 21 columns); omit from the public upload until its source and reuse terms are confirmed |
| `notes/Data-Source.txt` | Dataset and provenance notes |

## Questions explored

- How do sales, profit, and profit margin vary by year, region, category, and product?
- Which products and region/category/sub-category combinations have negative aggregate profit?
- How do observed profit outcomes vary across discount levels?
- Which order lines have the largest losses?

The discount comparison is descriptive. It does not establish that discounts caused losses.

## Data snapshot

- Order dates: January 4, 2011 to December 31, 2014
- Orders: 5,009
- Customers: 793
- Sales: $2,297,200.86
- Profit: $286,397.02
- Overall profit margin (profit / sales): 12.47%
- Rows with negative profit: 1,871

These totals were recalculated from the local CSV. The row count and date coverage match the project notes. The source CSV is not cleared for public redistribution yet, so these results cannot be independently reproduced from this repository alone.

## SQL setup

The SQL script expects the CSV to have been loaded into a PostgreSQL table named `public.superstore_orders`, with column names normalized to the snake_case names used in the queries (for example, `Order Date` to `order_date`). The script contains analysis queries; it does not create the table or load the CSV. Ensure `order_date` is a date and `sales`, `profit`, and `discount` are numeric before running it.

## Data source

The project note identifies Kaggle as the download source, but does not provide the dataset page URL or creator attribution. The source CSV is kept locally and should be omitted from the public upload until its license and attribution requirements are confirmed. Add the original dataset page and any required attribution here before publishing the data.

## Sharing checklist

1. Use `dashboard-preview.png` as the screenshot for the post.
2. Link the public repository or portfolio page after publishing it.
3. Include the dataset source page and attribution when known.
4. Avoid claiming causal effects from the discount comparison.
