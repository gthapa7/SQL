CREATE DATABASE market;
USE market;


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

SELECT COUNT(*)
FROM retail_sales;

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
-- 1. Retrieve ALL records FROM the dataset.
-- 2. Show only transactions_id, customer_id, AND total_sale.
-- 3. List sales WHERE total_sale IS greater than 500.
-- 4. Show transactions for the category Clothing.
-- 5. Display ALL sales made ON 2022-11-05.
-- 6. Retrieve unique categories of products.
-- 7. Find ALL sales WHERE quantity IS greater than 3.
-- 8. Show sales for customers aged below 30.
-- 9. Retrieve transactions WHERE gender IS Female.
-- 10. Display sales BETWEEN 2022-01-01 AND 2022-06-30.
-- 11. Show only unique sale_date VALUES.
-- 12. Find sales WITH price_per_unit less than 100.
-- 13. Retrieve sales WHERE cogs IS BETWEEN 50 AND 150.
-- 14. Display sales made exactly at 10:47:00.
-- 15. Show ALL transactions sorted BY total_sale descending.
-- 16. List top 10 transactions BY total_sale.
-- 17. Retrieve first 5 rows of the dataset.
-- 18. Display last 5 rows based ON transactions_id.
-- 19. Show sales WHERE both quantity IS 4 AND category IS Beauty.
-- 20. Find ALL sales excluding the Electronics category.

--    Category 1: Basic Queries (Selection & Filtering)
-- 1. Retrieve ALL records FROM the dataset.
SELECT * FROM retail_sales;
-- 2. Show only transactions_id, customer_id, AND total_sale.
SELECT transactions_id, customer_id, total_sale FROM retail_sales;
-- 3. List sales WHERE total_sale IS greater than 500.
SELECT *
FROM retail_sales
WHERE total_sale > 500;

-- 4. Show transactions for the category Clothing.
SELECT *
FROM retail_sales
WHERE category = 'clothing';
-- 5. Display ALL sales made ON 2022-11-05.
SELECT * 
FROM retail_sales
WHERE sale_date = '2022-11-05';
-- 6. Retrieve unique categories of products.
SELECT DISTINCT category
FROM retail_sales;

-- 7. Find ALL sales WHERE quantity IS greater than 3.
SELECT *
FROM retail_sales
WHERE quantity > 3;
-- 8. Show sales for customers aged below 30.
SELECT * 
FROM retail_sales
WHERE age < 30;

-- 9. Retrieve transactions WHERE gender IS Female.
SELECT *
FROM retail_sales
WHERE gender = 'Female';

-- 10. Display sales BETWEEN 2022-01-01 AND 2022-06-30.
SELECT * 
FROM retail_sales
WHERE sale_date BETWEEN '2022-01-01' AND '2022-06-30';

-- 11. Show only unique sale_date VALUES.
SELECT DISTINCT sale_date 
FROM retail_sales;
-- 12. Find sales WITH price_per_unit less than 100
SELECT *
FROM retail_sales
WHERE price_per_unit < 100;
-- 13. Retrieve sales WHERE cogs IS BETWEEN 50 AND 150.
SELECT * 
FROM retail_sales
WHERE cogs BETWEEN 50 AND 150;
-- 14. Display sales made exactly at 10:47:00.
SELECT *
FROM retail_sales
WHERE sale_time = '10:47:00';

-- 15. Show ALL transactions sorted BY total_sale descending.
SELECT * 
FROM retail_sales 
ORDER BY total_sale DESC;
-- 16. List top 10 transactions BY total_sale.
-- SELECT TOP 10 *-- 
SELECT * 
FROM retail_sales
ORDER BY total_sale DESC
LIMIT 10;
-- 17. Retrieve first 5 rows of the dataset.
SELECT * 
FROM retail_sales
LIMIT 5;
-- 18. Display last 5 rows based ON transactions_id.
SELECT *
FROM retail_sales
ORDER BY transactions_id DESC
LIMIT 5;
-- 19. Show sales WHERE both quantity IS 4 AND category IS Beauty.
SELECT * 
FROM retail_sales
WHERE quantity = 4 
AND category = 'Beauty';
-- 20. Find ALL sales excluding the Electronics category.
SELECT * 
FROM retail_sales
WHERE category != 'Electronics';


-- Category 2: Aggregations & Grouping
-- 21. Find the total sales amount for ALL transactions.
-- 22. COUNT total number of transactions.
-- 23. Find the average total_sale value.
-- 24. Show minimum AND maximum total_sale IN the dataset.
-- 25. COUNT sales per category.
-- 26. Find average price_per_unit for each category.
-- 27. COUNT sales grouped BY gender.
-- 28. Find total sales per customer.
-- 29. Show total quantity sold for Electronics.
-- 30. Find highest sale made BY a single transaction.
-- 31. Calculate total cost (cogs) per category.
-- 32. Show average age of customers per category.
-- 33. COUNT how many transactions happened each sale_date.
-- 34. Find the SUM of total sales for males vs females.
-- 35. Show the number of unique customers per category.
-- 36. Find the average quantity sold per transaction.
-- 37. Show highest AND lowest price_per_unit per category.
-- 38. COUNT sales grouped BY both category AND gender.
-- 39. Find total sales for each DAY of the week.
-- 40. Show average cogs per gender.

-- SOLUTIONS

-- 21. Find the total sales amount for ALL transactions.
SELECT SUM(total_sale)
FROM retail_sales;

-- 22. COUNT total number of transactions.
SELECT COUNT(transactions_id)
FROM retail_sales;

-- 23. Find the average total_sale value.
SELECT AVG(total_sale)
FROM retail_sales;

-- 24. Show minimum AND maximum total_sale IN the dataset.
SELECT MIN(total_sale) AS min_value, MAX(total_sale) AS max_value
FROM retail_sales;

-- 25. COUNT sales per category.
SELECT category, COUNT(total_sale)
FROM retail_sales
GROUP BY category;

-- 26. Find average price_per_unit for each category
SELECT category, AVG(price_per_unit)
FROM retail_sales
GROUP BY category;

-- 27. COUNT sales grouped BY gender.
SELECT COUNT(total_sale), gender
FROM retail_sales
GROUP BY gender;
-- 28. Find total sales per customer.
SELECT customer_id, SUM(total_sale)
FROM retail_sales
GROUP BY customer_id
ORDER BY customer_id ASC;
-- 29. Show total quantity sold for Electronics.
SELECT category, SUM(quantity) AS total_quantity
FROM retail_sales
WHERE category = 'Electronics'
GROUP BY category;


-- 30. Find highest sale made BY a single transaction.
SELECT MAX(total_sale) AS highest_sale
FROM retail_sales;

-- 31. Calculate total cost (cogs) per category.
SELECT category, SUM(cogs) AS total
FROM retail_sales
GROUP BY category;
-- 32. Show average age of customers per category.
SELECT category, AVG(age) AS average_age
FROM retail_sales
GROUP BY category;
-- 33. COUNT how many transactions happened each sale_date.
SELECT sale_date, COUNT(transactions_id) AS num_of_transc
FROM retail_sales
GROUP BY sale_date
ORDER BY sale_date;
-- 34. Find the SUM of total sales for males vs females.
SELECT SUM(total_sale), gender
FROM retail_sales
GROUP BY gender;
-- 35. Show the number of unique customers per category.
SELECT COUNT(DISTINCT customer_id) AS unique_customers, category
FROM retail_sales
GROUP BY category;
-- 36. Find the average quantity sold per transaction.
SELECT AVG(quantity), transactions_id
FROM retail_sales
GROUP BY transactions_id;
-- 37. Show highest AND lowest price_per_unit per category.
SELECT category, MAX(price_per_unit), MIN(price_per_unit)
FROM retail_sales
GROUP BY category;
-- 38. COUNT sales grouped BY both category AND gender.
SELECT category, gender, COUNT(total_sale)
FROM retail_sales
GROUP BY category, gender;
-- 39. Find total sales for each DAY of the week.

SELECT DAYNAME(sale_date) AS day_of_week, SUM(total_sale)
FROM retail_sales
GROUP BY dayname(sale_date);


-- 40. Show average cogs per gender.
SELECT AVG(cogs) AS average_cogs, gender
FROM retail_sales
GROUP BY gender;

-- Category 3: DATE & TIME Operations
-- 41. Extract YEAR FROM sale_date AND display it.
-- 42. Find total sales IN the YEAR 2022.
-- 43. Show total sales BY MONTH.
-- 44. Find transactions made IN November only.
-- 45. GROUP transactions BY weekday AND COUNT them.
-- 46. Display transactions that occurred after 6 PM.
-- 47. Show sales that happened ON weekends.
-- 48. Find earliest transaction DATE IN dataset.
-- 49. Find latest transaction DATE IN dataset.
-- 50. Show sales COUNT per HOUR of the DAY.
-- 51. GROUP total sales BY quarter of the YEAR.
-- 52. Show highest sale per MONTH.
-- 53. COUNT transactions IN January vs February.
-- 54. Find difference BETWEEN highest AND lowest monthly sales.
-- 55. Display average sales IN morning (before 12 PM) vs evening.
-- 56. Show transactions made ON 1st DAY of any MONTH.
-- 57. COUNT total transactions per season (Winter, Summer, etc.).
-- 58. Find sales trend per MONTH (increasing OR decreasing).
-- 59. Display days WITH zero transactions (if any).
-- 60. Find busiest HOUR of the DAY for sales.

-- Category 3: DATE & TIME Operations
-- 41. Extract YEAR FROM sale_date AND display it.
SELECT YEAR(sale_date) AS sale_year
FROM retail_sales;

-- 42. Find total sales IN the YEAR 2022.
SELECT SUM(total_sale) AS total
FROM retail_sales
WHERE YEAR(sale_date) = 2022;

-- 43. Show total sales BY MONTH.
SELECT 
    MONTH(sale_date) AS month_number,
    MONTHNAME(sale_date) AS month_name, 
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH(sale_date), MONTHNAME(sale_date)  
ORDER BY month_number;


-- 44. Find transactions made IN November only.
SELECT monthname(sale_date) AS MONTH, SUM(total_sale) AS total_sale
FROM retail_sales
GROUP BY MONTH
HAVING MONTH = 'November';
-- 45. GROUP transactions BY weekday AND COUNT them.
SELECT DAYNAME(sale_date) AS weekday,
       COUNT(transactions_id) AS transaction_count
FROM retail_sales
GROUP BY weekday
ORDER BY FIELD(weekday, 'Monday', 'Tuesday', 'Wednesday', 'Thursday', 'Friday', 'Saturday', 'Sunday');


-- 46. Display transactions that occurred after 6 PM.
SELECT *
FROM retail_sales
WHERE sale_time > '18:00:00';


-- 47. Show sales that happened ON weekends.
SELECT * 
FROM retail_sales
WHERE dayofweek(sale_date) IN (1,7);
-- 48. Find earliest transaction DATE IN dataset.
SELECT MIN(sale_date) AS earliest_transaction_date
FROM retail_sales;
-- 49. Find latest transaction DATE IN dataset.
SELECT MAX(sale_date) AS latest_transaction_date
FROM retail_sales;
-- 50. Show sales COUNT per HOUR of the DAY.
SELECT HOUR(sale_time) AS hour_of_day,
       COUNT(transactions_id) AS sales_count
FROM retail_sales
GROUP BY hour_of_day
ORDER BY hour_of_day;

-- 51. GROUP total sales BY quarter of the YEAR.
SELECT QUARTER(sale_date) AS quarter,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY quarter
ORDER BY quarter;


-- 52. Show highest sale per MONTH.
SELECT MONTH(sale_date)AS monthnumber,
		monthname(sale_date) AS nam, 
        MAX(total_sale) AS highest_sale
FROM retail_sales
GROUP BY monthnumber, nam
ORDER BY monthname(sale_date);

-- 53. COUNT transactions IN January vs February.
SELECT MONTHNAME(sale_date) AS MONTH,
       COUNT(transactions_id) AS transaction_count
FROM retail_sales
WHERE MONTH(sale_date) IN (1, 2)
GROUP BY MONTH
ORDER BY MONTH ASC;

-- 54. Find difference BETWEEN highest AND lowest monthly sales.
SELECT 
    (MAX(monthly_sales) - MIN(monthly_sales)) AS sales_difference
FROM (
    SELECT 
        MONTH(sale_date) AS month_number,
        SUM(total_sale) AS monthly_sales
    FROM retail_sales
    GROUP BY month_number
) AS monthly_totals;

-- 55. Display average sales IN morning (before 12 PM) vs evening.
SELECT AVG(total_sale) AS morning_avg_sale
FROM retail_sales
WHERE HOUR(sale_time) < 12;

SELECT AVG(total_sale) AS evening_avg_sale
FROM retail_sales
WHERE HOUR(sale_time) >= 12;



-- 56. Show transactions made ON 1st DAY of any MONTH
SELECT *
FROM retail_sales
WHERE DAY(sale_date) = 1;

-- 57. COUNT total transactions per season (Winter, Summer, etc.).

-- 58. Find sales trend per MONTH (increasing OR decreasing).
SELECT DATE_FORMAT(sale_date, '%Y-%m') AS MONTH,
       SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH
ORDER BY MONTH;


-- 59. Display days WITH zero transactions (if any).

-- 60. Find busiest HOUR of the DAY for sales.
SELECT HOUR(sale_time) AS HOUR,
       COUNT(*) AS transaction_count
FROM retail_sales
GROUP BY HOUR
ORDER BY transaction_count DESC
LIMIT 1;



-- Category 4: Joins & Subqueries (Simulated)
-- 61. JOIN customer_id WITH a customers TABLE to show names (simulated)
-- 62. Retrieve customers who spent more than average total_sale.
SELECT *
FROM retail_sales
WHERE total_sale > (SELECT AVG(total_sale) AS average
			FROM retail_sales );

-- 63. Find transactions WHERE price_per_unit IS above the category average.
SELECT *
FROM retail_sales r1
WHERE price_per_unit > (
    SELECT AVG(price_per_unit)
    FROM retail_sales r2
    WHERE r1.category = r2.category
);

-- 64. Show sales WHERE cogs IS highest for each category.
SELECT * 
FROM retail_sales r1
WHERE cogs = (
				SELECT MAX(cogs)
				FROM retail_sales r2
                WHERE r1.category = r2.category);
-- 65. List customers who bought FROM more than one category
SELECT customer_id 
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT category) >1;

-- 66. Find categories WHERE female sales exceed male sales.
SELECT category
FROM retail_sales
GROUP BY category
HAVING SUM(CASE WHEN gender = 'Female' THEN total_sale ELSE 0 END) > 
SUM(CASE WHEN gender = 'Male' THEN total_sale ELSE 0 END);

-- 67. Show top 5 highest spenders.
SELECT customer_id, SUM(total_sale) AS spenders
FROM retail_sales
GROUP BY customer_id
ORDER BY spenders DESC
LIMIT 5;

-- 68. Retrieve sales made BY the oldest customer.
SELECT * 
FROM retail_sales
WHERE age = (SELECT MAX(age) FROM retail_sales);



-- 69. Show transactions WITH quantity above category average.
SELECT *
FROM retail_sales r1
WHERE quantity > (
					SELECT AVG(quantity)
                    FROM retail_sales r2
                    WHERE r1.category = r2.category);

-- 70. Find customers who made more than 10 purchases.
SELECT customer_id, COUNT(*) AS total_purchases
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(*) > 10;
                    
-- 71. Show customers who only purchased FROM Beauty category.
SELECT customer_id
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(DISTINCT category) = 1
   AND MAX(category) = 'Beauty';

-- 72. Retrieve transactions WITH total_sale greater than twice the average.
SELECT * 
FROM retail_sales
WHERE total_sale >(
					SELECT 2 * AVG(total_sale)
                    FROM retail_sales );
-- 73. Find minimum sale per category using subquery.
SELECT category, total_sale
FROM retail_sales r1
WHERE total_sale = (
					SELECT MIN(total_sale)
                    FROM retail_sales r2
                    WHERE r1.category = r2.category);

-- 74. Show customers who never purchased Electronics.
SELECT DISTINCT customer_id
FROM retail_sales
WHERE customer_id NOT IN (SELECT customer_id
						FROM retail_sales
						WHERE category = 'Electronics'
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

-- 77. Find customers whose average purchase value IS above 400.
SELECT customer_id, AVG(total_sale) AS avg_purchase
FROM retail_sales
GROUP BY customer_id
HAVING AVG(total_sale) > 400;

-- 78. Show top 3 categories BY revenue.
SELECT category, SUM(total_sale) AS total_revenue
FROM retail_sales
GROUP BY category
ORDER BY total_revenue DESC
LIMIT 3;

-- 79. Find transactions WHERE cogs IS 70% of total_sale.
SELECT *
FROM retail_sales
WHERE cogs = total_sale * 0.7;

-- 80. Retrieve sales WHERE quantity IS equal to category’s MAX quantity.
SELECT * 
FROM retail_sales r1
WHERE quantity IN (SELECT MAX(quantity)
					FROM retail_sales r2
                    WHERE r1.category = r2.category
                    );


-- Category 5: Intermediate Problems
-- 81. CREATE a view showing customer_id, total_sales, AND average quantity.
CREATE view customer_sales_summary AS 
SELECT customer_id, SUM(total_sale), AVG(quantity) 
FROM retail_sales
GROUP BY customer_id;

SELECT * FROM customer_sales_summary;
-- 82. Write query to RANK transactions BY total_sale.
SELECT 
customer_id, transactions_id, total_sale,
RANK() OVER(ORDER BY total_sale DESC) AS sale_rank
FROM retail_sales;

SELECT 
    transactions_id,
    total_sale,
    DENSE_RANK() OVER (ORDER BY total_sale DESC)
FROM retail_sales;

-- 83. Display cumulative sales per DAY.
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

-- 87. USE window function to RANK customers BY sales per category.
SELECT 
customer_id, category, total_sale,
RANK() OVER(PARTITION BY category ORDER BY total_sale DESC) AS sale_rank
FROM retail_sales;



-- 88. Calculate profit margin (total_sale - cogs) for each transaction.

SELECT
		customer_id,
        transactions_id,
        total_sale,
        cogs,
        (total_sale - cogs) AS profit,
        round(((total_sale - cogs)/total_sale)* 100, 2)AS profit_margin
FROM retail_sales;
-- 89. Find top 5 customers contributing most revenue.
SELECT customer_id,
		SUM(total_sale) AS revenue
FROM retail_sales
GROUP BY customer_id
ORDER BY revenue DESC
LIMIT 5;
-- 90. Display repeat customers (more than 1 transaction).
SELECT COUNT(customer_id) AS repeaters
FROM retail_sales
GROUP BY customer_id
HAVING COUNT(customer_id) > 1;
SELECT 
	CASE 
		WHEN age BETWEEN 18 AND 25 THEN '18-25'
        WHEN age BETWEEN 26 AND 35 THEN '26-35'
        WHEN age BETWEEN 36 AND 45 THEN '36-45'
        WHEN age BETWEEN 46 AND 60 THEN '46-60'
        ELSE '60+'
    END AS age_group,
    SUM(total_sale) AS total_sales
FROM retail_sales 
GROUP BY age_group 
ORDER BY age_group;
    

-- 92. COUNT male vs female purchases BY category.
SELECT 
		CASE
			WHEN gender = 'Female' THEN 'female'
            ELSE 'Male'
            END AS gender_category,
            COUNT(total_sale) AS purchases
FROM retail_sales
GROUP BY gender_category;
-- 93. Find highest sales DAY of each MONTH.

-- 94. Show difference BETWEEN highest AND lowest transaction per DAY
SELECT 
    DATE(sale_date) AS sale_day,
    MAX(total_sale) AS highest_sale,
    MIN(total_sale) AS lowest_sale,
    (MAX(total_sale) - MIN(total_sale)) AS difference
FROM retail_sales
GROUP BY DATE(sale_date)
ORDER BY sale_day;

-- 95. Calculate running total of sales per MONTH.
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

-- 96. Find customer WITH longest gap BETWEEN two purchases.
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

-- 97. Identify seasonality pattern IN sales (MONTH-wise).
SELECT 
    MONTH(sale_date) AS month_num,
    SUM(total_sale) AS total_sales
FROM retail_sales
GROUP BY MONTH(sale_date)
ORDER BY month_num;

-- 98. Find percentage of transactions WHERE quantity = 4.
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

-- 100. CREATE summary report combining total sales, average cogs, AND COUNT per category.
SELECT 
    category,
    SUM(total_sale) AS total_sales,
    AVG(cogs) AS average_cogs,
    COUNT(*) AS transaction_count
FROM retail_sales
GROUP BY category
ORDER BY total_sales DESC;

