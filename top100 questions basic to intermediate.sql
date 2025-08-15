create database market;
use market;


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
    total_sale int
);

select count(*)
from retail_sales;

SET SQL_SAFE_UPDATES = 0;


DELETE FROM retail_sales
WHERE transactions_id IS NULL
   OR sale_date IS NULL
   OR sale_time IS NULL
   OR customer_id IS NULL
   OR gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR quantity IS NULL
   OR price_per_unit IS NULL
   OR cogs IS NULL
   OR total_sale IS NULL;
   
   SET SQL_SAFE_UPDATES = 1;
   
   
--    Category 1: Basic Queries (Selection & Filtering)
-- 1. Retrieve all records from the dataset.
-- 2. Show only transactions_id, customer_id, and total_sale.
-- 3. List sales where total_sale is greater than 500.
-- 4. Show transactions for the category Clothing.
-- 5. Display all sales made on 2022-11-05.
-- 6. Retrieve unique categories of products.
-- 7. Find all sales where quantity is greater than 3.
-- 8. Show sales for customers aged below 30.
-- 9. Retrieve transactions where gender is Female.
-- 10. Display sales between 2022-01-01 and 2022-06-30.
-- 11. Show only unique sale_date values.
-- 12. Find sales with price_per_unit less than 100.
-- 13. Retrieve sales where cogs is between 50 and 150.
-- 14. Display sales made exactly at 10:47:00.
-- 15. Show all transactions sorted by total_sale descending.
-- 16. List top 10 transactions by total_sale.
-- 17. Retrieve first 5 rows of the dataset.
-- 18. Display last 5 rows based on transactions_id.
-- 19. Show sales where both quantity is 4 and category is Beauty.
-- 20. Find all sales excluding the Electronics category.

--    Category 1: Basic Queries (Selection & Filtering)
-- 1. Retrieve all records from the dataset.
select * from retail_sales;
-- 2. Show only transactions_id, customer_id, and total_sale.
select transactions_id, customer_id, total_sale from retail_sales;
-- 3. List sales where total_sale is greater than 500.
select *
from retail_sales
where total_sale > 500;

-- 4. Show transactions for the category Clothing.
select *
from retail_sales
where category = 'clothing';
-- 5. Display all sales made on 2022-11-05.
select * 
from retail_sales
where sale_date = '2022-11-05';
-- 6. Retrieve unique categories of products.
select distinct category
from retail_sales;

-- 7. Find all sales where quantity is greater than 3.
select *
from retail_sales
where quantity > 3;
-- 8. Show sales for customers aged below 30.
select * 
from retail_sales
where age < 30;

-- 9. Retrieve transactions where gender is Female.
select *
from retail_sales
where gender = 'Female';

-- 10. Display sales between 2022-01-01 and 2022-06-30.
select * 
from retail_sales
where  '2022-01-01' < sale_date < '2022-06-30';

-- 11. Show only unique sale_date values.
select distinct sale_date 
from retail_sales;
-- 12. Find sales with price_per_unit less than 100
select *
from retail_sales
where price_per_unit < 100;
-- 13. Retrieve sales where cogs is between 50 and 150.
select * 
from retail_sales
where cogs between 50 and 150;
-- 14. Display sales made exactly at 10:47:00.
select *
from retail_sales
where sale_time = '10:47:00';

-- 15. Show all transactions sorted by total_sale descending.
select * 
from retail_sales 
order by total_sale desc;
-- 16. List top 10 transactions by total_sale.
-- select TOP 10 *-- 
select * 
from retail_sales
order by total_sale desc
limit 10;
-- 17. Retrieve first 5 rows of the dataset.
select * 
from retail_sales
limit 5;
-- 18. Display last 5 rows based on transactions_id.
SELECT *
FROM retail_sales
ORDER BY transactions_id DESC
LIMIT 5;
-- 19. Show sales where both quantity is 4 and category is Beauty.
select * 
from retail_sales
where quantity = 4 
and category = 'Beauty';
-- 20. Find all sales excluding the Electronics category.
select * 
from retail_sales
where category != 'Electronics';


-- Category 2: Aggregations & Grouping
-- 21. Find the total sales amount for all transactions.
-- 22. Count total number of transactions.
-- 23. Find the average total_sale value.
-- 24. Show minimum and maximum total_sale in the dataset.
-- 25. Count sales per category.
-- 26. Find average price_per_unit for each category.
-- 27. Count sales grouped by gender.
-- 28. Find total sales per customer.
-- 29. Show total quantity sold for Electronics.
-- 30. Find highest sale made by a single transaction.
-- 31. Calculate total cost (cogs) per category.
-- 32. Show average age of customers per category.
-- 33. Count how many transactions happened each sale_date.
-- 34. Find the sum of total sales for males vs females.
-- 35. Show the number of unique customers per category.
-- 36. Find the average quantity sold per transaction.
-- 37. Show highest and lowest price_per_unit per category.
-- 38. Count sales grouped by both category and gender.
-- 39. Find total sales for each day of the week.
-- 40. Show average cogs per gender.

-- SOLUTIONS

-- 21. Find the total sales amount for all transactions.
select sum(total_sale)
from retail_sales;

-- 22. Count total number of transactions.
select count(transactions_id)
from retail_sales;

-- 23. Find the average total_sale value.
select avg(total_sale)
from retail_sales;

-- 24. Show minimum and maximum total_sale in the dataset.
select min(total_sale) as min_value, max(total_sale) as max_value
from retail_sales;

-- 25. Count sales per category.
select category, count(total_sale)
from retail_sales
group by category;

-- 26. Find average price_per_unit for each category
select category, avg(price_per_unit)
from retail_sales
group by category;

-- 27. Count sales grouped by gender.
select count(total_sale), gender
from retail_sales
group by gender;
-- 28. Find total sales per customer.
select customer_id, sum(total_sale)
from retail_sales
group by customer_id
order by customer_id asc;
-- 29. Show total quantity sold for Electronics.
SELECT category, SUM(quantity) AS total_quantity
FROM retail_sales
WHERE category = 'Electronics'
GROUP BY category;


-- 30. Find highest sale made by a single transaction.
SELECT MAX(total_sale) AS highest_sale
FROM retail_sales;

-- 31. Calculate total cost (cogs) per category.
select category, sum(cogs) as total
from retail_sales
group by category;
-- 32. Show average age of customers per category.
select category, avg(age) as average_age
from retail_sales
group by category;
-- 33. Count how many transactions happened each sale_date.
select sale_date, count(transactions_id) as num_of_transc
from retail_sales
group by sale_date
order by sale_date;
-- 34. Find the sum of total sales for males vs females.
select sum(total_sale), gender
from retail_sales
group by gender;
-- 35. Show the number of unique customers per category.
select count(distinct customer_id) as unique_customers, category
from retail_sales
group by category;
-- 36. Find the average quantity sold per transaction.
select avg(quantity), transactions_id
from retail_sales
group by transactions_id;
-- 37. Show highest and lowest price_per_unit per category.
select category, max(price_per_unit), min(price_per_unit)
from retail_sales
group by category;
-- 38. Count sales grouped by both category and gender.
select category, gender, count(total_sale)
from retail_sales
group by category, gender;
-- 39. Find total sales for each day of the week.

SELECT DAYNAME(sale_date) AS day_of_week, SUM(total_sale)
FROM retail_sales
GROUP BY dayname(sale_date);


-- 40. Show average cogs per gender.
select avg(cogs) as average_cogs, gender
from retail_sales
group by gender;

-- Category 3: Date & Time Operations
-- 41. Extract year from sale_date and display it.
-- 42. Find total sales in the year 2022.
-- 43. Show total sales by month.
-- 44. Find transactions made in November only.
-- 45. Group transactions by weekday and count them.
-- 46. Display transactions that occurred after 6 PM.
-- 47. Show sales that happened on weekends.
-- 48. Find earliest transaction date in dataset.
-- 49. Find latest transaction date in dataset.
-- 50. Show sales count per hour of the day.
-- 51. Group total sales by quarter of the year.
-- 52. Show highest sale per month.
-- 53. Count transactions in January vs February.
-- 54. Find difference between highest and lowest monthly sales.
-- 55. Display average sales in morning (before 12 PM) vs evening.
-- 56. Show transactions made on 1st day of any month.
-- 57. Count total transactions per season (Winter, Summer, etc.).
-- 58. Find sales trend per month (increasing or decreasing).
-- 59. Display days with zero transactions (if any).
-- 60. Find busiest hour of the day for sales.

-- Category 3: Date & Time Operations
-- 41. Extract year from sale_date and display it.
select year(sale_date) as sale_year
from retail_sales;

-- 42. Find total sales in the year 2022.
select sum(total_sale) as total
from retail_sales
where year(sale_date) = 2022;

-- 43. Show total sales by month.
SELECT 
    MONTH(sale_date) AS month_number,
    MONTHNAME(sale_date) AS month_name, 
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH(sale_date), MONTHNAME(sale_date)  
ORDER BY month_number;


-- 44. Find transactions made in November only.
select monthname(sale_date) as month, sum(total_sale) as total_sale
from retail_sales
group by month
having month = 'November';
-- 45. Group transactions by weekday and count them.
SELECT DAYNAME(sale_date) AS weekday,
       COUNT(transactions_id) AS transaction_count
FROM retail_sales
GROUP BY weekday
ORDER BY FIELD(weekday, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');


-- 46. Display transactions that occurred after 6 PM.
SELECT *
FROM retail_sales
WHERE sale_time > '18:00:00';


-- 47. Show sales that happened on weekends.
select * 
from retail_sales
where dayofweek(sale_date) in (1,7);
-- 48. Find earliest transaction date in dataset.
select min(sale_date) as earliest_transaction_date
from retail_sales;
-- 49. Find latest transaction date in dataset.
select max(sale_date) as earliest_transaction_date
from retail_sales;
-- 50. Show sales count per hour of the day.
SELECT HOUR(sale_time) AS hour_of_day,
       COUNT(transactions_id) AS sales_count
FROM retail_sales
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 51. Group total sales by quarter of the year.
SELECT QUARTER(sale_date) AS quarter,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY quarter
ORDER BY quarter;


-- 52. Show highest sale per month.
select month(sale_date)as monthnumber,
		monthname(sale_date) as nam, 
        max(total_sale) as highest_sale
from retail_sales
group by monthnumber, nam
order by monthname(sale_date);

-- 53. Count transactions in January vs February.
SELECT MONTHNAME(sale_date) AS month,
       COUNT(transactions_id) AS transaction_count
FROM retail_sales
WHERE MONTH(sale_date) IN (1, 2)
GROUP BY month
ORDER BY MONTH asc;

-- 54. Find difference between highest and lowest monthly sales.
SELECT 
    (MAX(monthly_sales) - MIN(monthly_sales)) AS sales_difference
FROM (
    SELECT 
        MONTH(sale_date) AS month_number,
        SUM(total_sale) AS monthly_sales
    FROM retail_sales
    GROUP BY month_number
) AS monthly_totals;

-- 55. Display average sales in morning (before 12 PM) vs evening.
select avg(total_sale) as morning_avg_sale
from retail_sales
where hour(sale_time) < '12:00:00';

SELECT AVG(total_sale) AS evening_avg_sale
FROM retail_sales
WHERE HOUR(sale_time) >= 12;



-- 56. Show transactions made on 1st day of any month
SELECT *
FROM retail_sales
WHERE DAY(sale_date) = 1;

-- 57. Count total transactions per season (Winter, Summer, etc.).

-- 58. Find sales trend per month (increasing or decreasing).
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS month,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY month
ORDER BY month;


-- 59. Display days with zero transactions (if any).

-- 60. Find busiest hour of the day for sales.
SELECT HOUR(sale_time) AS hour,
       COUNT(*) AS transaction_count
FROM retail_sales
GROUP BY hour
ORDER BY transaction_count DESC
LIMIT 1;



-- Category 4: Joins & Subqueries (Simulated)
-- 61. Join customer_id with a customers table to show names (simulated)
-- 62. Retrieve customers who spent more than average total_sale.
select *
from retail_sales
where total_sale > (select avg(total_sale) as average
			from retail_sales );

-- 63. Find transactions where price_per_unit is above the category average.
SELECT *
FROM retail_sales r1
WHERE price_per_unit > (
    SELECT AVG(price_per_unit)
    FROM retail_sales r2
    WHERE r1.category = r2.category
);

-- 64. Show sales where cogs is highest for each category.
select * 
from retail_sales r1
where cogs = (
				select max(cogs)
				from retail_sales r2
                where r1.category = r2.category);
-- 65. List customers who bought from more than one category
select customer_id 
from retail_sales
group by customer_id
having count(distinct category) >1;

-- 66. Find categories where female sales exceed male sales.
select category
from retail_sales
group by category
having sum(case when gender = 'Female' then total_sale else 0 end) > 
sum(case when gender = 'Male' then total_sale else 0 end);

-- 67. Show top 5 highest spenders.
select customer_id, sum(total_sale) as spenders
from retail_sales
group by customer_id
order by spenders desc
limit 5;

-- 68. Retrieve sales made by the oldest customer.
select * 
from retail_sales
where age = (select max(age) from retail_sales);



-- 69. Show transactions with quantity above category average.
select *
FROM retail_sales r1
where quantity > (
					select avg(quantity)
                    from retail_sales r2
                    where r1.category = r2.category);

-- 70. Find customers who made more than 10 purchases.
SELECT customer_id, COUNT(*) AS total_purchases
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(*) > 10;
                    
-- 71. Show customers who only purchased from Beauty category.
SELECT customer_id
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT category) = 1
   AND MAX(category) = 'Beauty';

-- 72. Retrieve transactions with total_sale greater than twice the average.
select * 
from retail_sales
where total_sale >(
					select 2 * avg(total_sale)
                    from retail_sales );
-- 73. Find minimum sale per category using subquery.
select category, total_sale
from retail_sales r1
where total_sale = (
					select min(total_sale)
                    from retail_sales r2
                    where r1.category = r2.category);

-- 74. Show customers who never purchased Electronics.
select distinct customer_id
from retail_sales
where customer_id not in (select customer_id
						from retail_sales
						where category = 'Electronics'
                        );
-- 75. Show highest sale per customer using subquery.
SELECT customer_id, total_sale
FROM retail_sales r1
WHERE total_sale = (
    SELECT MAX(total_sale)
    FROM retail_sales r2
    WHERE r1.customer_id = r2.customer_id
);

-- 76. Retrieve categories contributing more than 50% of total sales.
SELECT category,
       SUM(total_sale) AS category_total
FROM retail_sales
GROUP BY category
HAVING SUM(total_sale) > (
    SELECT SUM(total_sale) * 0.5
    FROM retail_sales
);

-- 77. Find customers whose average purchase value is above 400.
SELECT customer_id, AVG(total_sale) AS avg_purchase
FROM retail_sales
GROUP BY customer_id
HAVING AVG(total_sale) > 400;

-- 78. Show top 3 categories by revenue.
SELECT category, SUM(total_sale) AS total_revenue
FROM retail_sales
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 3;

-- 79. Find transactions where cogs is 70% of total_sale.
select *
from retail_sales
where cogs = total_sale * 0.7;

-- 80. Retrieve sales where quantity is equal to category’s max quantity.
select * 
from retail_sales r1
where quantity in (select max(quantity)
					from retail_sales r2
                    where r1.category = r2.category
                    );


-- Category 5: Intermediate Problems
-- 81. Create a view showing customer_id, total_sales, and average quantity.
create view customer_sales_summary as 
select customer_id, sum(total_sale), avg(quantity) 
from retail_sales
group by customer_id;

select * from customer_sales_summary;
-- 82. Write query to rank transactions by total_sale.
select 
customer_id, transactions_id, total_sale,
rank() over(order by total_sale desc) as sale_rank
from retail_sales;

SELECT 
    transactions_id,
    total_sale,
    DENSE_RANK() OVER (ORDER BY total_sale DESC)
FROM retail_sales;

-- 83. Display cumulative sales per day.
WITH daily AS (
    SELECT 
        sale_date,
        SUM(total_sale) AS daily_sales
    FROM retail_sales
    GROUP BY sale_date
)
SELECT 
    sale_date,
    daily_sales,
    SUM(daily_sales) OVER (ORDER BY sale_date) AS cumulative_sales
FROM daily
ORDER BY sale_date;


-- 84. Show moving average of total sales (last 3 days).
SELECT
    sale_date,
    SUM(total_sale) AS daily_sales,
    AVG(SUM(total_sale)) OVER (
        ORDER BY sale_date
        ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
    ) AS moving_avg_3days
FROM retail_sales
GROUP BY sale_date
ORDER BY sale_date;

-- 85. Find percentage contribution of each category to total sales.
SELECT
    category,
    SUM(total_sale) AS category_sales,
    ROUND( (SUM(total_sale) * 100.0) / (SELECT SUM(total_sale) FROM retail_sales), 2) AS percentage_contribution
FROM retail_sales
GROUP BY category
ORDER BY percentage_contribution DESC;

-- 86. Show daily sales growth rate.
WITH daily AS (
    SELECT 
        sale_date,
        SUM(total_sale) AS daily_sales
    FROM retail_sales
    GROUP BY sale_date
)
SELECT 
    sale_date,
    daily_sales,
    ROUND(
        ((daily_sales - LAG(daily_sales) OVER (ORDER BY sale_date)) 
        / LAG(daily_sales) OVER (ORDER BY sale_date)) * 100, 2
    ) AS growth_rate_percent
FROM daily
ORDER BY sale_date;

-- 87. Use window function to rank customers by sales per category.
select 
customer_id, category, total_sale,
rank() over(partition by category order by total_sale desc) as sale_rank
from retail_sales;



-- 88. Calculate profit margin (total_sale - cogs) for each transaction.

select
		customer_id,
        transactions_id,
        total_sale,
        cogs,
        (total_sale - cogs) as profit,
        round(((total_sale - cogs)/total_sale)* 100, 2)as profit_margin
from retail_sales;
-- 89. Find top 5 customers contributing most revenue.
select customer_id,
		sum(total_sale) as revenue
from retail_sales
group by customer_id
order by revenue desc
limit 5;
-- 90. Display repeat customers (more than 1 transaction).
select count(customer_id) as repeaters
from retail_sales
group by customer_id
having count(customer_id) > 1;
select 
	case 
		when age between 18 and 25 then '18-25'
        when age between 26 and 35 then '26-35'
        when age between 36 and 45 then '36-45'
        when age between 46 and 60 then '46-60'
        else '60+'
    end as age_group,
    sum(total_sale) as total_sales
from retail_sales 
group by age_group 
order by age_group;
    

-- 92. Count male vs female purchases by category.
select 
		case
			when gender = 'Female' then 'female'
            else 'Male'
            end as gender_category,
            count(total_sale) as purchases
from retail_sales
group by gender_category;
-- 93. Find highest sales day of each month.

-- 94. Show difference between highest and lowest transaction per day
SELECT 
    DATE(sale_date) AS sale_day,
    MAX(total_sale) AS highest_sale,
    MIN(total_sale) AS lowest_sale,
    (MAX(total_sale) - MIN(total_sale)) AS difference
FROM retail_sales
GROUP BY DATE(sale_date)
ORDER BY sale_day;

-- 95. Calculate running total of sales per month.
WITH monthly_sales AS (
    SELECT 
        YEAR(sale_date) AS year_num,
        MONTH(sale_date) AS month_num,
        SUM(total_sale) AS monthly_total
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
)
SELECT 
    year_num,
    month_num,
    monthly_total,
    SUM(monthly_total) OVER (ORDER BY year_num, month_num) AS running_total
FROM monthly_sales
ORDER BY year_num, month_num;

-- 96. Find customer with longest gap between two purchases.
WITH purchase_gaps AS (
    SELECT 
        customer_id,
        sale_date,
        DATEDIFF(sale_date, LAG(sale_date) OVER (PARTITION BY customer_id ORDER BY sale_date)) AS gap_days
    FROM retail_sales
)
SELECT customer_id, MAX(gap_days) AS longest_gap
FROM purchase_gaps
GROUP BY customer_id
ORDER BY longest_gap DESC
LIMIT 1;

-- 97. Identify seasonality pattern in sales (month-wise).
SELECT 
    MONTH(sale_date) AS month_num,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH(sale_date)
ORDER BY month_num;

-- 98. Find percentage of transactions where quantity = 4.
SELECT 
    ROUND(
        (COUNT(CASE WHEN quantity = 4 THEN 1 END) * 100.0) / COUNT(*), 
        2
    ) AS percentage_quantity_4
FROM retail_sales;

-- 99. Show sales above 90th percentile of total sales.
WITH threshold AS (
    SELECT PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY total_sale) AS p90
    FROM retail_sales
)
SELECT *
FROM retail_sales
WHERE total_sale > (SELECT p90 FROM threshold);

-- 100. Create summary report combining total sales, average cogs, and count per category.
SELECT 
    category,
    SUM(total_sale) AS total_sales,
    AVG(cogs) AS average_cogs,
    COUNT(*) AS transaction_count
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

