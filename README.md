# Superstore Sales Analysis

An end-to-end sales and profit analysis of a retail superstore dataset (51,290 orders, 2011 to 2014), built with **Excel** (pivot tables and dashboard), **SQL** (SQLite, window functions) and **Power BI** (planned).

---

## Project goal
Find out which categories, regions and discount levels make money, which ones lose money, and what the business should change.

## Dataset
Superstore dataset from Kaggle, saved as `data/raw/superstore.zip`. Unzip it to get `superstore.csv`.

| Metric | Value |
|---|---|
| Rows (orders) | 51,290 |
| Years | 2011 to 2014 |
| Total sales | 12,642,905 |
| Total profit | 1,467,457 |
| Profit margin | 11.6% |
| Total quantity | 178,312 |

## Tools
| Tool | Used for | Location |
|---|---|---|
| Excel | Data cleaning, pivot tables, interactive dashboard | `excel/` |
| SQL (SQLite, DB Browser) | Table design with constraints, aggregation, `LAG()`, `RANK()`, `ROW_NUMBER()` | `sql/` |
| Power BI | Interactive dashboard (planned) | `dashboard/` (to add) |

---

## 1. Excel analysis

The workbook is `excel/Excel_Dashboard/super_store_dashboard.xlsx`.

### Pivot tables
Built from the cleaned data with `Insert > PivotTable`. Each pivot uses one dimension in Rows and Sum of Sales and Sum of Profit in Values.

| Pivot | Rows | Shows |
|---|---|---|
| Month | Month | Sales and profit trend across the year |
| Region | Region | Which regions sell the most and earn the most |
| Category | Category | Furniture, Office Supplies, Technology |
| Sub-Category | Sub-Category | Which items make or lose money |

![Pivot tables](excel/Excel_Dashboard_Screenshot/Pivot_table.png)

### Dashboard
The dashboard sits on one sheet with:
- **Slicers / dropdowns**: Year, Market, Segment (yellow cells) to filter the whole sheet
- **KPI cards**: Total Sales, Total Profit, Profit Margin, Quantity
- **Four charts**: Sales and Profit by Month, by Region, by Category, and by Sub-Category

![Excel dashboard](excel/Excel_Dashboard_Screenshot/dashboard_screenshot.png)

### Excel report
The supporting report view summarizes the dashboard metrics and detailed pivot outputs.

![Excel report](excel/Excel_Dashboard_Screenshot/Report.png)

---

## 2. SQL analysis

All SQL is in `sql/` and runs in SQLite.

### Folder structure
```
sql/
  00_schema.sql                       table design with constraints (run first)
  01_total_sales_profit.sql           Q1: total sales and profit
  02_category_region_performance.sql  Q2: performance by category (and region)
  03_loss_sub_categories.sql          Q3: sub-categories with negative profit
  04_monthly_sales_trend.sql          Q4: monthly sales trend
  05_month_over_month_change.sql      Q5: month-over-month % change (LAG)
  06_top_customers.sql                Q6: top 10 customers (RANK)
  07_discount_vs_profit.sql           Q7: discount vs average profit
  extra_01_region_profit_margin.sql   practice: profit margin by region
  extra_02_top_category_per_year.sql  practice: top category per year (ROW_NUMBER, PARTITION BY)
  extra_03_frequent_customers.sql     practice: customers with 5+ unique orders
  extra_04_shipping_delay.sql         practice: shipping delay by ship mode (julianday)
  extra_05_segment_share.sql          practice: share of sales by segment (window over aggregate)
  extra_06_running_sales.sql          practice: running total of sales by date
```

### SQL concepts covered
- Table creation with `PRIMARY KEY`, `NOT NULL` and `CHECK` constraints
- Aggregation with `GROUP BY`, `HAVING`, `ORDER BY`
- Date handling with `strftime()` and `julianday()`
- CTEs (`WITH`)
- Window functions: `LAG()`, `RANK()`, `ROW_NUMBER()`, `SUM() OVER()`

---

## 3. Key findings

1. **Technology is the top category**: 4.74M sales and 664K profit. **Office Supplies** earns 518K profit on 3.79M sales. **Furniture** has 4.11M sales but only 285K profit.
2. **Tables is the only sub-category at a loss**: about -64K. Other sub-categories are profitable, though some (Fasteners, Labels) are small.
3. **Discounts destroy profit**: orders with no discount average about 61 profit each. Average profit turns negative above roughly 20% discount, and at 55% to 85% discount the average loss per order is between about -315 and -1,534.
4. **Sales peak in the second half of the year**: September to December have the highest monthly sales (December is the highest at 1.58M). February is the lowest month (544K).
5. **Region margins vary widely**: Canada (26.6%) and North Asia (19.5%) are the most profitable. Southeast Asia (2.0%), EMEA (5.5%) and South (8.8%) are the least.

## 4. Recommendations
- **Cap discounts at about 20%** and approve anything higher case by case. Discount is the clearest driver of loss.
- **Review Tables pricing or cost**, or stop discounting them.
- **Review cost and pricing in Southeast Asia and EMEA**, where margins are lowest.
- **Plan stock and marketing for September to December**, when sales are highest, and push promotions in February, when sales are lowest.

---

## How to run this project
1. Unzip `data/raw/superstore.zip` to get `superstore.csv`.
2. Open DB Browser for SQLite, run `sql/00_schema.sql` to create the `superstore` table.
3. Import `superstore.csv` into the table (File > Import > Table from CSV, choose "existing table").
4. Run any query from `sql/`.
5. Open `excel/Excel_Dashboard/super_store_dashboard.xlsx` to see the pivots and dashboard.

## Project structure
```
superstore-sales-analysis/
  data/
    raw/                          superstore.zip
  excel/
    Excel_Dashboard/              super_store_dashboard.xlsx
    Excel_Dashboard_Screenshot/   Pivot_table.png, dashboard_screenshot.png, Report.png
  sql/                            schema and 13 query files
  README.md
```
