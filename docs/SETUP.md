# Setup Guide

This guide shows how to load the CSV files into a local database.

## Reproducibility Checklist

- Confirm table row counts match expectations.
- Run the verification queries below.
- Save 1-2 result tables to data/ and note their file names in README.
- Add charts to docs/ and list them in README.

## MySQL 8+

1. Create a database and tables.

```sql
CREATE DATABASE sql_practice;
USE sql_practice;

CREATE TABLE retail_sales (
  transactions_id INT,
  sale_date DATE,
  sale_time TIME,
  customer_id INT,
  gender VARCHAR(10),
  age INT,
  category VARCHAR(50),
  quantity INT,
  price_per_unit DECIMAL(10,2),
  cogs DECIMAL(10,2),
  total_sale INT
);

CREATE TABLE job_trends (
  id INT,
  date DATE,
  location VARCHAR(100),
  unemployment_rate DECIMAL(5,2),
  job_postings INT,
  in_demand_skills TEXT,
  average_age INT,
  college_degree_percentage INT
);
```

2. Import the CSV files.

```sql
LOAD DATA LOCAL INFILE 'data/retail_sales.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

LOAD DATA LOCAL INFILE 'data/job_trends.csv'
INTO TABLE job_trends
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

Note: You may need `SET GLOBAL local_infile = 1;` or a client flag to allow local file imports.

If you use MySQL on macOS, use absolute paths for `LOAD DATA LOCAL INFILE` (for example, `/Users/yourname/Desktop/SQL/data/retail_sales.csv`).

## PostgreSQL 13+

1. Create tables.

```sql
CREATE TABLE retail_sales (
  transactions_id INT,
  sale_date DATE,
  sale_time TIME,
  customer_id INT,
  gender VARCHAR(10),
  age INT,
  category VARCHAR(50),
  quantity INT,
  price_per_unit NUMERIC(10,2),
  cogs NUMERIC(10,2),
  total_sale INT
);

CREATE TABLE job_trends (
  id INT,
  date DATE,
  location VARCHAR(100),
  unemployment_rate NUMERIC(5,2),
  job_postings INT,
  in_demand_skills TEXT,
  average_age INT,
  college_degree_percentage INT
);
```

2. Import with `\copy` from the repo root.

```sql
\copy retail_sales FROM 'data/retail_sales.csv' WITH (FORMAT csv, HEADER true);
\copy job_trends FROM 'data/job_trends.csv' WITH (FORMAT csv, HEADER true);
```

## SQLite 3

1. Create tables and import.

```sql
.mode csv
.import data/retail_sales.csv retail_sales
.import data/job_trends.csv job_trends
```

SQLite imports all columns as TEXT unless you create the tables first. If you want strong typing, run the `CREATE TABLE` statements from the MySQL section before importing.

## Verification Queries

Run these after loading data to confirm success.

```sql
SELECT COUNT(*) AS retail_sales_rows FROM retail_sales;
SELECT COUNT(*) AS job_trends_rows FROM job_trends;

SELECT MIN(sale_date) AS retail_min_date,
       MAX(sale_date) AS retail_max_date
FROM retail_sales;

SELECT MIN(date) AS jobs_min_date,
       MAX(date) AS jobs_max_date
FROM job_trends;
```

## Expected Outputs (placeholders)

- Retail sales row count: 2000
- Job trends row count: 1000
- Retail date range: 2022-01-01 to 2023-12-31
- Job trends date range: 2023-07-31 to 2025-07-28
