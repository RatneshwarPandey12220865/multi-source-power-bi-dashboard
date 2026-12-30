# Multi-source Power BI dashboard with quality checks

Combines PostgreSQL, CSV and Excel data in one Power BI model, with a page that checks for duplicates, missing values and totals that do not match.

Data: the Olist Brazilian e-commerce dataset, about 99,000 orders from 2016 to 2018.

| Source | Tables |
|---|---|
| PostgreSQL | Orders, order items, customers |
| CSV | Payments, products |
| Excel | Sellers, category names in English, Brazilian states |

## What the quality checks find

| Check | Issues |
|---|---|
| Duplicate keys | 0 |
| Blank keys | 0 |
| Delivered orders with no delivery date | 8 |
| Products with no category | 610 |
| Products whose category has no English name | 13 |
| Orders with no items | 775 |
| Orders with no payment | 1 |
| Order items whose product is not in the product file | 0 |
| Orders where payments differ from items plus freight by more than R$ 0.05 | 323 |

`sql/02_quality_checks.sql` runs the checks that need only the PostgreSQL tables.

## Setting it up

You need Power BI Desktop and PostgreSQL.

1. Load the database. In PowerShell, from this folder:

       powershell -ExecutionPolicy Bypass -File .\sql\load_postgres.ps1

   It asks for your PostgreSQL password, then creates and fills a database called `olist`. If PostgreSQL 18 is not in its default folder, add `-Bin` and the path to your `bin` folder.
2. Open `powerbi/OlistDashboard.pbip`.
3. Go to **Transform data > Edit parameters** and set `ProjectFolder` to the path of this folder on your PC, ending with a backslash.
4. Click **Refresh now** in the bar above the report and enter your PostgreSQL login when asked. If the bar comes back, click it again: the first refresh links the tables and the second loads the data, which can take a couple of minutes.
5. If a bar about pending changes appears, click **Apply changes**.

## Data credit

Brazilian E-Commerce Public Dataset: Olist, from `olist/work-at-olist-data`. Kaggle lists it under CC BY-NC-SA 4.0, so it is for non-commercial use.
