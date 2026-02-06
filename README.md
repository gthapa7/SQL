# SQL Analysis Portfolio

Practical SQL analysis on retail sales and job-market trends with reproducible queries and documented results.

## Objective

Use real-world datasets to analyze retail performance and labor-market signals, then summarize insights that support data-driven decision-making.

## Approach

- Load CSVs into a local database.
- Validate schema and clean missing records.
- Build reusable queries for aggregation, ranking, and trend analysis.
- Capture key outputs and summarize insights.

## Key Insights

- Total retail sales were 911,720 across 2,000 transactions.
- Electronics was the top category by sales (313,810 total sales).
- Monthly retail sales peaked in 2022-12 (72,880) and were lowest in 2022-02 (16,110).
- Austin had the highest average job postings (2,798.18).
- Unemployment rate ranged by 13.0 points across the dataset.

## Results Artifacts

- data/retail_sales_monthly.csv
- data/retail_category_summary.csv
- data/job_trends_location_summary.csv
- docs/retail_sales_monthly.png
- docs/job_postings_top10.png

## Structure

```
.
data/
   job_trends.csv
   retail_sales.csv
docs/
   SETUP.md
sql/
   job_trends.sql
   retail_sales_top100.sql
```

## Datasets

### retail_sales.csv

Columns: `transactions_id`, `sale_date`, `sale_time`, `customer_id`, `gender`, `age`, `category`, `quantity`, `price_per_unit`, `cogs`, `total_sale`.

### job_trends.csv

Columns: `id`, `date`, `location`, `unemployment_rate`, `job_postings`, `in_demand_skills`, `average_age`, `college_degree_percentage`.

## SQL Scripts

- `sql/retail_sales_top100.sql`: 100 structured questions and solutions (basic to intermediate).
- `sql/job_trends.sql`: advanced querying (subqueries, window functions, analytics patterns).

## Skills and Tools

- SQL (joins, window functions, subqueries, aggregates)
- Data cleaning and validation
- Trend analysis and ranking
- MySQL or PostgreSQL (examples included)

## Quick Start

1. Load the CSVs into your database (MySQL, Postgres, or SQLite).
2. Run the scripts in the `sql/` folder.

Setup notes and copy-paste import commands are in [docs/SETUP.md](docs/SETUP.md).

Results and charts are summarized in [docs/RESULTS.md](docs/RESULTS.md).

## Notes

- Most queries are MySQL-friendly. For Postgres or SQLite, adjust date/time functions as needed.
- If you spot a bug or have improvements, open a PR or issue.

Enjoy exploring the queries and building your SQL skills.