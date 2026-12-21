# Superstore Sales Analysis

Sales and profit analysis of a retail superstore dataset (51,290 orders, 2011 to 2014) using **Excel**, **SQL (SQLite, window functions)** and **Power BI** (coming next).

## Dataset
Superstore dataset from Kaggle, zipped at `data/raw/superstore.zip`. Unzip it to get `superstore.csv`.

## Tools
- **Excel**: data cleaning, pivot tables, dashboard (`excel/Excel_Dashboard/`)
- **SQL (SQLite / DB Browser)**: table design with constraints, aggregation, `LAG()`, `RANK()`, `ROW_NUMBER()` (`sql/`)
- **Power BI**: interactive dashboard (planned)

## Key numbers
- Total sales: 12,642,905 (about 12.64M)
- Total profit: 1,467,457 (about 1.47M), overall profit margin about 11.6%

## Key findings
1. **Technology** gives the highest sales (4.74M) and profit (663K). **Office Supplies** is close behind on profit (518K) with lower sales. **Furniture** has the most sales among the lower-profit categories (4.11M sales, 285K profit).
2. **Tables** is the only sub-category with a total loss (about -64K). Other sub-categories such as Envelopes, Supplies, Labels and Fasteners are profitable but small.
3. **Discount hurts profit.** Orders with no discount earn an average profit of about 61 per order. Average profit turns negative once the discount goes above about 20%, and is most negative at high discounts (for example, about -526 per order at 57% and about -1,534 per order at 85%).
4. **Region margins vary a lot.** Canada (26.6%) and North Asia (19.5%) have the highest profit margin. Southeast Asia (2.0%), EMEA (5.5%) and South (8.8%) have the lowest.

## Recommendations
- Limit discounts to around 20% or less, and review any sales with higher discounts before approving them.
- Review pricing and cost for Tables, or stop discounting them.
- Look at cost-to-serve and pricing in Southeast Asia and EMEA, where margins are lowest.

## Folder structure
```
data/
  raw/                       original dataset (superstore.zip)
excel/
  Excel_Dashboard/           cleaned workbook with pivots and dashboard
  Excel_Dashboard_Screenshot/ screenshots of pivot table and dashboard
sql/
  00_schema.sql              table design with constraints
  01 to 07                   main 7 analysis questions
  extra_01 to extra_06       extra practice queries
```

## How to run the SQL
1. Unzip `data/raw/superstore.zip` to get `superstore.csv`.
2. Run `sql/00_schema.sql` in DB Browser for SQLite to create the table.
3. Import `superstore.csv` into the `superstore` table (File > Import > Table from CSV, choose "existing table").
4. Run any query file from `sql/`.
