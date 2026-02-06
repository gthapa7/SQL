

-- 🔹 Subqueries (20 questions)
-- 1. Find ALL locations WHERE the job postings are above the average job postings across ALL locations.
SELECT location
FROM job_trends
WHERE job_postings >(
					SELECT AVG(job_postings)
					FROM job_trends);
                    
                    
-- 2. List the records WHERE the unemployment rate IS higher than the average for that location.
SELECT * 
FROM job_trends j1 
WHERE unemployment_rate > ( SELECT AVG(unemployment_rate)
							FROM job_trends j2
                            WHERE j1.location = j2.location);



-- 3. Find the location WITH the highest average job postings using a subquery.
SELECT location
FROM (SELECT location, AVG(job_postings) AS average_job_post
		FROM job_trends
        GROUP BY location
        ) AS avg_table
WHERE average_job_post = (
							SELECT MAX(average_job_post)
                            FROM (SELECT AVG(job_postings) AS average_job_post
							FROM job_trends
							GROUP BY location
                            ) AS inner_avg
);
                            


-- 4. Show the top 5 records WITH the lowest unemployment rate using a subquery.
SELECT * 
FROM job_trends
WHERE id IN ( SELECT id 
			FROM job_trends
            ORDER BY unemployment_rate ASC
            LIMIT 5);

-- 5. List locations that have more job postings than any IN 'Chicago'.
SELECT location
FROM job_trends j1
WHERE job_postings > any(
					SELECT MAX(job_postings)
					FROM job_trends
					WHERE location = 'Chicago');
-- 6. Find the average unemployment rate for dates after 2024-01-01.
SELECT AVG(unemployment_rate)
FROM job_trends
WHERE DATE IN(
			SELECT DATE 
			FROM job_trends
			WHERE DATE > '2024-01-01');

-- 7. SELECT ALL records WHERE the average_age IS greater than the average across ALL rows.
SELECT * 
FROM job_trends
WHERE average_age > (
					    SELECT AVG(average_age)
                        FROM job_trends
                        );


-- 8. Find the IN-demand skills IN locations WITH below-average unemployment.
SELECT location,AVG(unemployment_rate) AS avg_unemployment,
		group_concat(DISTINCT in_demand_skills,',') AS skills
FROM job_trends
GROUP BY location
HAVING AVG(unemployment_rate) < 
								(SELECT AVG(unemployment_rate)
                                FROM job_trends);


-- 9. List job postings WHERE the number IS equal to the MAX postings IN the dataset.
SELECT job_postings
FROM job_trends
WHERE job_postings = (SELECT MAX(job_postings)
						FROM job_trends);

-- 10. Show locations WHERE college degree percentage IS higher than that IN 'New York'.
SELECT *
FROM job_trends
WHERE college_degree_percentage > any(
									SELECT college_degree_percentage
                                    FROM job_trends
                                    WHERE location = 'New York');

-- 11. Find the records WHERE the unemployment rate equals the minimum rate IN the dataset.
SELECT * 
FROM job_trends
WHERE unemployment_rate = (SELECT MIN(unemployment_rate) FROM job_trends);

-- 12. Find the latest DATE for each location AND return the associated job postings.
SELECT MAX(DATE) AS latest_date, location
FROM job_trends
GROUP BY location;


SELECT location, DATE, job_postings
FROM (
		SELECT *, ROW_NUMBER() OVER(PARTITION BY location ORDER BY DATE DESC) AS rn
        FROM job_trends
        ) t
WHERE rn = 1
LIMIT 25;

-- 13. Return ALL locations whose job_postings exceed the MAX postings IN '2024'.
SELECT *
FROM job_trends
WHERE job_postings > (
						SELECT MAX(job_postings)
						FROM job_trends
						WHERE YEAR(DATE) > 2024);


-- 14. Find ALL cities whose average_age IS WITHIN 5 years of the global average.
SELECT DISTINCT location
FROM job_trends
WHERE abs(average_age - ( SELECT AVG(average_age)
							FROM job_trends
						)) <=5;


-- 15. SELECT records FROM locations that appear more than once.
SELECT * 
FROM job_trends
WHERE location IN(
					SELECT location
					FROM job_trends
					GROUP BY location
					HAVING COUNT(location) > 1);


-- 16. Show the dates WHERE job_postings were above the 90th percentile.
SELECT DATE
FROM job_trends
WHERE job_postings > (
    SELECT PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY job_postings) 
    FROM job_trends
);

WITH ranked AS( 
SELECT DATE, job_postings,
		NTILE(100) OVER( ORDER BY job_postings) AS percentile_rank
        FROM job_trends
        )
SELECT DATE
FROM ranked
WHERE percentile_rank> 90;

-- 17. Get ALL records WHERE the job_postings are IN the top 10 across the entire dataset.
SELECT *
FROM job_trends
ORDER BY job_postings DESC
LIMIT 10;

SELECT *
FROM job_trends
WHERE job_postings IN (
    SELECT DISTINCT job_postings
    FROM job_trends
    ORDER BY job_postings DESC
    LIMIT 10
);

-- 18. Find records FROM locations whose total job_postings exceed 10,000.
SELECT * 
FROM job_trends
WHERE location IN(
					SELECT location
					FROM job_trends
					GROUP BY location
					HAVING SUM(job_postings) > 10000);





-- 19. List ALL locations that have ever had an unemployment rate higher than 12%.
WITH ranked AS ( SELECT location,unemployment_rate,
			NTILE(100) OVER (PARTITION BY location ORDER BY unemployment_rate ) AS percentile_rate
            FROM job_trends
            )
SELECT location
FROM ranked
WHERE percentile_rate > 12;            


SELECT location
FROM job_trends
WHERE unemployment_rate > 12;
            

-- 20. Find locations WHERE job_postings are lower than the minimum IN 'Houston'.
SELECT location
FROM job_trends
WHERE job_postings < (
				SELECT MIN(job_postings)
				FROM job_trends
				WHERE location = 'Houston');

--  RANK() AND DENSE_RANK() (20 questions)
-- 21. RANK each row BY unemployment_rate IN descending ORDER.
SELECT *,
		RANK() OVER (ORDER BY unemployment_rate DESC) AS ranking_by_dec
        FROM job_trends;


-- 22. USE DENSE_RANK to RANK job_postings for each location.

SELECT *,
		DENSE_RANK() OVER (PARTITION BY location ORDER BY job_postings) AS rank_by_joB_posting
        FROM job_trends;
-- 23. RANK locations BY average_age.
SELECT AVG(average_age),location,
		RANK() OVER(ORDER BY AVG(average_age) DESC) AS rank_by_avg_age
        FROM job_trends
        GROUP BY location;

-- 24. Show the top 3 ranked locations per DATE based ON job_postings.
SELECT location, job_postings,
			RANK() OVER (PARTITION BY location ORDER BY job_postings DESC) AS rank_by_date
            FROM job_trends
            LIMIT 3;--   wrong approach
            
SELECT * 
FROM ( 
		SELECT DATE, location,job_postings,
        DENSE_RANK() OVER(PARTITION BY DATE ORDER BY job_postings DESC) AS rank_by_date
        FROM job_trends
        ) ranked
WHERE rank_by_date <=3;

-- 25. Apply DENSE_RANK OVER locations based ON unemployment_rate per YEAR.
SELECT *,
		DENSE_RANK() OVER (PARTITION BY YEAR(DATE) ORDER BY unemployment_rate ASC) AS unemployment_rate_by_year
        FROM job_trends
        ;

-- 26. RANK dates BY number of job_postings (global).
SELECT DATE,
		SUM(job_postings) AS global_postings,
        RANK() OVER (ORDER BY SUM(job_postings) DESC) AS rank_by_date_globally 
FROM job_trends
GROUP BY DATE
ORDER BY rank_by_date_globally;   



-- 27. Get ALL rows WHERE the RANK of college_degree_percentage IS <= 5.
SELECT *
FROM ( 
SELECT *,
		RANK() OVER (ORDER BY college_degree_percentage DESC) AS rank_college
FROM job_trends
		) ranked_jobs
WHERE rank_college <= 5;



WITH ranked_jobs AS ( 
SELECT * ,
		 DENSE_RANK() OVER(ORDER BY college_degree_percentage DESC ) AS rank_college
         FROM job_trends
         )
SELECT * 
FROM ranked_jobs
WHERE rank_college <=5;
-- 28. Find the lowest ranked location based ON job_postings.

WITH low_ranked AS (
		SELECT *,
			DENSE_RANK() OVER (PARTITION BY location ORDER BY job_postings DESC) AS rnk_location_by_job
            FROM job_trends
            )
SELECT MIN(rnk_location_by_job), location
FROM low_ranked
GROUP BY location;



-- 29. Compare the outputs of RANK AND DENSE_RANK ON job_postings.
SELECT job_postings,
		RANK() OVER (ORDER BY job_postings) AS rnk,
        DENSE_RANK() OVER (ORDER BY job_postings) AS densernk
        FROM job_trends
        ;
        

-- 30. Get the 2nd highest ranked record for each location.
WITH ranked_location AS (
SELECT *,
		DENSE_RANK() OVER (PARTITION BY location ORDER BY id DESC) rnk_location
        FROM job_trends
        
)
SELECT * 
FROM ranked_location
WHERE rnk_location =2;
-- 31. USE RANK to find ties IN average_age.
WITH ranked_ages AS (
    SELECT *,
           RANK() OVER (ORDER BY average_age) AS age_rank
    FROM job_trends
),
ties AS (
    SELECT age_rank
    FROM ranked_ages
    GROUP BY age_rank
    HAVING COUNT(*) > 1
)
SELECT *
FROM ranked_ages
WHERE age_rank IN (SELECT age_rank FROM ties)
ORDER BY age_rank;





-- 32. RANK locations WHERE the unemployment rate IS under 8%.
WITH ranked_location AS (
		SELECT *,
				RANK() OVER (PARTITION BY location ORDER BY unemployment_rate DESC) AS rnk_unemp_rate
                FROM job_trends
                )
SELECT * 
FROM ranked_location
WHERE unemployment_rate < 8;





-- 33. Show RANK of job_postings WITHIN each YEAR.

SELECT *, 
		RANK() OVER (PARTITION BY YEAR(DATE) ORDER BY job_postings DESC) AS job_post_within_year
        FROM job_trends;

-- 34. Show locations that RANK IN the top 3 for college_degree_percentage.
WITH ranked_city AS(
SELECT *, 
		DENSE_RANK() OVER(PARTITION BY location ORDER BY college_degree_percentage DESC) AS rnk_top_three
        FROM job_trends
        
        )
SELECT *
FROM ranked_city
WHERE rnk_top_three <=3; -- it does take the data FROM the inside city top 3 ranked data

WITH location_agg AS (
		SELECT location ,
        AVG(college_degree_percentage) AS average_percentage
        FROM job_trends
        GROUP BY location
        ),
ranked_location AS (
			SELECT location,
            DENSE_RANK() OVER (ORDER BY average_percentage DESC) AS ranked_top_three
            FROM location_agg
            )
SELECT * 
FROM ranked_location
WHERE ranked_top_three <= 3;

-- 35. DENSE_RANK ALL entries based ON DATE AND location jointly.
SELECT *,
		DENSE_RANK() OVER (ORDER BY DATE,location) AS dense_rnk_date_location
        FROM job_trends;




-- 36. RANK average_age across locations AND find the median RANK.
WITH avg_age AS (
		SELECT location,
				AVG(average_age) AS average
                FROM job_trends
                GROUP BY location
			),
ranked_age AS (


SELECT *,
		RANK() OVER(ORDER BY average DESC) AS rnk_age
        FROM avg_age
        )
SELECT PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY rnk_age ) AS median_rank
FROM ranked_age;



-- 37. Show difference IN RANK BETWEEN job_postings AND unemployment_rate per location.
WITH location_stats AS (
    SELECT 
        location,
        SUM(job_postings) AS total_job_postings,
        AVG(unemployment_rate) AS avg_unemployment_rate
    FROM job_trends
    GROUP BY location
),
rnk_table AS (
    SELECT 
        location,
        cast(RANK() OVER (ORDER BY total_job_postings DESC) AS signed) AS job_rnk,
        cast(RANK() OVER (ORDER BY avg_unemployment_rate DESC) AS signed) AS unemp_rnk
    FROM location_stats
)
SELECT 
    location,
    job_rnk,
    unemp_rnk,
    (job_rnk - unemp_rnk) AS difference_bet_loc
FROM rnk_table
ORDER BY difference_bet_loc;


-- 38. DENSE_RANK average_age descending AND filter top 10.
WITH ranked AS (
		SELECT *, 
			DENSE_RANK() OVER (ORDER BY average_age DESC) AS top_ten_average
            FROM job_trends
            )
SELECT * 
FROM ranked
WHERE top_ten_average <=10
ORDER BY top_ten_average,average_age DESC;

-- 39. RANK ALL rows BY job_postings descending AND fetch 5th ranked.
WITH job AS (
		SELECT *,
			RANK() OVER(ORDER BY job_postings DESC) AS rnk_job
            FROM job_trends
            )
SELECT * 
FROM job
WHERE rnk_job = 5;


-- 40. USE both RANK AND DENSE_RANK to RANK job_postings AND compare outputs.
SELECT 
		job_postings,
		RANK() OVER(ORDER BY job_postings) AS rnk,
        DENSE_RANK() OVER (ORDER BY job_postings) AS dense_rnk
FROM job_trends;

-- 🔹 LEAD() AND LAG() (20 questions)
-- 41. USE LEAD to get the next DATE’s job_postings for each location.

SELECT location, DATE, job_postings,
			lead(job_postings) OVER(PARTITION BY location ORDER BY DATE) AS next_job_postings
		FROM job_trends;
		

-- 42. USE LAG to get the previous unemployment rate.
SELECT location, unemployment_rate,
		lag(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS prev_unempolyment_rate
	FROM job_trends;

-- 43. Compute the change IN job_postings using LEAD AND LAG.
SELECT location, DATE, job_postings,
		lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) next_job_postings,
        lag(job_postings) OVER(PARTITION BY location ORDER BY DATE) AS prev_job_postings,
        lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) - job_postings AS change_with_next,
        job_postings - lag(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS change_with_prev
        
	FROM job_trends;
    
    
WITH difference AS(
				SELECT location, DATE, job_postings,
		lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) next_job_postings,
        lag(job_postings) OVER(PARTITION BY location ORDER BY DATE) AS prev_job_postings
	FROM job_trends
    )
SELECT location, DATE, job_postings,next_job_postings,prev_job_postings,
					next_job_postings - job_postings AS change_to_next,
                    job_postings - prev_job_postings AS change_to_prev
FROM difference;
		

-- 44. Compare average_age change OVER TIME per location using LAG.

SELECT location, DATE,average_age,
		lag(average_age) OVER (PARTITION BY location ORDER BY DATE) AS prev_age,
        average_age - lag(average_age) OVER(PARTITION BY location ORDER BY DATE) AS change_in_average_age
        
FROM job_trends;
-- 45. USE LEAD to track if unemployment IS increasing.
SELECT location, DATE, unemployment_rate,
		lead(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS next_unemployment_age,
        lead(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) - unemployment_rate AS growth_in_rate
	FROM job_trends;

-- 46. Identify WHEN college_degree_percentage increases using LAG.
SELECT 
    location,
    DATE,
    college_degree_percentage,
    LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY DATE) AS prev_degree_percentage,
    college_degree_percentage - LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY DATE) AS change_in_degree_percentage,

CASE WHEN college_degree_percentage > LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY DATE) THEN "increase"
	WHEN college_degree_percentage < LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY DATE) THEN 'decrease'
    ELSE 'not increase'
END AS comparision
FROM job_trends;

-- 47. Get job_postings difference BETWEEN two dates using LAG.
SELECT
    location,
    DATE,
    job_postings,
    LAG(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS prev_job_postings,
    job_postings - LAG(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS job_postings_diff
FROM job_trends;



-- 48. USE LEAD to find the next average_age per location.
SELECT location, DATE, average_age,
		lead(average_age) OVER (PARTITION BY location ORDER BY DATE) AS next_average_age
	FROM job_trends;

-- 49. Find WHEN job_postings dropped using LEAD.
SELECT
    location,
    DATE,
    job_postings,
    Lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS next_job_postings,
    Lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) - job_postings AS comparision,
    
CASE WHEN Lead(job_postings) OVER (PARTITION BY location ORDER BY DATE) < job_postings THEN 'decreased'
		ELSE 'increased'
	END AS comparision_with
FROM job_trends;



-- 50. USE LAG to calculate backward unemployment rate delta.
SELECT
    location,
    DATE,
    unemployment_rate,
    LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS prev_unemployment_rate,
    unemployment_rate - LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS unemployment_rate_delta
FROM job_trends;

-- 51. Track WHEN a location hits new MAX job_postings using LAG.
SELECT
    location,
    DATE,
    job_postings,
    MAX(job_postings) OVER (
        PARTITION BY location 
        ORDER BY DATE 
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
    ) AS prev_max_job_postings,
    CASE
        WHEN job_postings > 
             MAX(job_postings) OVER (
                 PARTITION BY location 
                 ORDER BY DATE 
                 ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
             )
        THEN 'New Max'
        ELSE 'Not New Max'
    END AS is_new_max
FROM job_trends;


-- 52. Calculate % change IN job_postings WITH LEAD.
SELECT
    location,
    DATE,
    job_postings,
    LEAD(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS next_job_postings,
    CASE
        WHEN job_postings = 0 THEN NULL -- avoid division BY zero
        ELSE ROUND(
            ((LEAD(job_postings) OVER (PARTITION BY location ORDER BY DATE) - job_postings) * 100.0) / job_postings,
            2
        )
    END AS pct_change_job_postings
FROM
    job_trends
ORDER BY
    location,
    DATE;

-- 53. USE LAG to find last in_demand_skills for each location.
SELECT location, DATE, in_demand_skills,
	lag(in_demand_skills) OVER(PARTITION BY location ORDER BY DATE) AS last_in_demand_skills
FROM job_trends
ORDER BY location,DATE;


-- 54. Check if college_degree_percentage IS consistent using LAG.

SELECT location, DATE, college_degree_percentage,
		lag(college_degree_percentage) OVER(PARTITION BY location ORDER BY DATE) AS prev_college_grad,
        college_degree_percentage - lag(college_degree_percentage) OVER(PARTITION BY location ORDER BY DATE) AS comparision,
        
CASE WHEN college_degree_percentage - lag(college_degree_percentage) OVER(PARTITION BY location ORDER BY DATE) = 0 THEN 'consistent'
	ELSE 'inconsistent'
    END AS result
FROM job_trends;



-- 55. USE LEAD to predict job_postings of next MONTH.
WITH Monthly_data AS (
SELECT location,
		DATE_FORMAT(DATE, '%Y-%m-01') AS month_start,
        SUM(job_postings) AS total_job_postings
	FROM job_trends
    GROUP BY location,month_start
    )
SELECT 
		location,month_start,total_job_postings,
        lead(total_job_postings) OVER (PARTITION BY location ORDER BY month_start ) AS next_total_job_postings
	FROM Monthly_data
    ORDER BY location, month_start;



-- 56. Identify trends IN unemployment rate using LAG per location.

WITH unemployment_cte AS (
    SELECT
        location,
        DATE,
        unemployment_rate,
        LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS prev_unemployment_rate
    FROM
        job_trends
)
SELECT
    location,
    DATE,
    unemployment_rate,
    prev_unemployment_rate,
    CASE
        WHEN unemployment_rate > prev_unemployment_rate THEN 'increased'
        WHEN unemployment_rate < prev_unemployment_rate THEN 'decreased'
        WHEN unemployment_rate = prev_unemployment_rate THEN 'no change'
        ELSE 'no previous data'
    END AS trend
FROM
    unemployment_cte
ORDER BY
    location,
    DATE;

-- 57. Compare skill SET changes WITH LEAD for same location.
SELECT
    location,
    DATE,
    in_demand_skills,
    LEAD(in_demand_skills) OVER (PARTITION BY location ORDER BY DATE) AS next_in_demand_skills
FROM
    job_trends
ORDER BY
    location,
    DATE;




-- 58. USE LAG to get previous DATE per location.
SELECT location, DATE,
		lag(DATE) OVER (PARTITION BY location ORDER BY DATE) AS prev_date
	FROM job_trends;
    
    
-- 59. Show rows WHERE LAG(job_postings) IS NULL.
WITH null_check AS (
SELECT location, job_postings, DATE,
		lag(job_postings) OVER(PARTITION BY location ORDER BY DATE) AS prev_job_postings
        FROM job_trends
        )
SELECT 
	location,
    DATE,
    job_postings,
    prev_job_postings
FROM null_check
        WHERE prev_job_postings IS NULL;

-- 60. Combine LAG AND LEAD to get 3-DAY window trend of job_postings.

SELECT location,DATE,job_postings,
		lag(job_postings) OVER (PARTITION BY location ORDER BY DATE) AS prev_postings,
        lead(job_postings) OVER(PARTITION BY location ORDER BY DATE) AS next_postings
	FROM job_trends
    ORDER BY 
		location,
        DATE
    LIMIT 3;
    
    
-- 🔹 CTE + NTILE() + PERCENT_RANK() + CUME_DIST() (20 questions)
-- 61. USE a CTE to get average job_postings per location AND filter > 3000.
WITH avg_table AS (
		SELECT AVG(job_postings) AS avg_job_postings, location
        FROM job_trends
        GROUP BY location
        )
SELECT location,
        avg_job_postings
	FROM avg_table
    WHERE avg_job_postings < 3000;
    
    
-- 62. USE NTILE(4) to bucket job_postings INTO quartiles.
SELECT location,
		job_postings,
        NTILE(4) OVER(PARTITION BY location ORDER BY job_postings) AS quartile
        
	FROM job_trends;


-- 63. USE PERCENT_RANK() OVER job_postings per location.
SELECT 
		location,
        job_postings,
        round(percent_rank() OVER (PARTITION BY location ORDER BY job_postings),2) AS percentile_rank
        
	FROM job_trends;


-- 64. USE CTE to calculate average college_degree_percentage per YEAR.
WITH college_data AS (
			SELECT YEAR(DATE) AS YEAR,
				AVG(college_degree_percentage) AS avg_of_degree
		FROM job_trends
		GROUP BY YEAR(DATE)
        )
SELECT * 
FROM college_data
ORDER BY YEAR;



-- 65. USE CUME_DIST() to find distribution of unemployment_rate.

SELECT location,
		unemployment_rate,
	cume_dist() OVER (PARTITION BY location ORDER BY unemployment_rate) AS distribution_of_rate
    FROM job_trends;


-- 66. USE NTILE(10) ON average_age to split INTO deciles.
SELECT 
		location,
        average_age,
        NTILE(10) OVER(PARTITION BY location ORDER BY average_age) AS deciles
        FROM job_trends;
        

-- 67. USE CTE to show locations WITH increasing unemployment trend.
WITH trends AS (
    SELECT 
        location,
        DATE,
        unemployment_rate,
        LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY DATE) AS prev_rate
    FROM 
        job_trends
)
SELECT 
    location,
    DATE,
    unemployment_rate,
    prev_rate
FROM 
    trends
WHERE 
    unemployment_rate > prev_rate
ORDER BY 
    location, DATE;                                                                                                                                                                                                           

-- 68. USE PERCENT_RANK to find top 5% IN job_postings.
WITH ranking AS (
SELECT 
		location,
        job_postings,
        percent_rank() OVER (PARTITION BY location ORDER BY job_postings) AS top_five_percent
	FROM job_trends
)
SELECT 
		*
FROM ranking
WHERE 
		top_five_percent >= 0.95
ORDER BY location,job_postings DESC;


-- 69. USE CTE to filter locations WITH above-average skills.
WITH avg_skills AS (
    SELECT 
        AVG(in_demand_skills_score) AS avg_skill
    FROM 
        job_trends
)
SELECT 
    location,
    in_demand_skills_score
FROM 
    job_trends, avg_skills
WHERE 
    in_demand_skills_score > avg_skills.avg_skill
ORDER BY 
    location;


-- 70. USE CUME_DIST() OVER job_postings to find high performers.
WITH cume AS (
    SELECT
        location,
        job_postings,
        CUME_DIST() OVER (PARTITION BY location ORDER BY job_postings) AS cume_dist
    FROM
        job_trends
)
SELECT
    location,
    job_postings,
    cume_dist
FROM
    cume
WHERE
    cume_dist >= 0.9  -- top 10% performers
ORDER BY
    location, job_postings DESC;


-- 71. USE NTILE to GROUP job_postings AND average WITHIN each GROUP.
WITH calculator AS (
		SELECT location,
			job_postings,
            NTILE(5) OVER (PARTITION BY location ORDER BY job_postings) AS pentagon
		FROM job_trends
        )
SELECT location, pentagon,
	AVG(job_postings) AS average
FROM calculator
GROUP BY location, pentagon
ORDER BY location,pentagon;

-- 72. USE CTE to RANK skills BY popularity.


-- 73. USE PERCENT_RANK per DATE to identify top performing dates.
WITH ranked_dates AS (
    SELECT
        DATE,
        location,
        job_postings,
        PERCENT_RANK() OVER (PARTITION BY location ORDER BY job_postings DESC) AS percent_ranking
    FROM
        job_trends
)
SELECT
    DATE,
    location,
    job_postings,
    percent_ranking
FROM
    ranked_dates
WHERE
    percent_ranking >= 0.95  -- top 5% performing dates
ORDER BY
    location, percent_ranking;


-- 74. USE CUME_DIST ON average_age to find senior-heavy entries.
WITH age_distribution AS (
    SELECT
        location,
        average_age,
        CUME_DIST() OVER (PARTITION BY location ORDER BY average_age) AS cume_dist
    FROM
        job_trends
)
SELECT
    location,
    average_age,
    cume_dist
FROM
    age_distribution
WHERE
    cume_dist >= 0.9  -- top 10% oldest entries
ORDER BY
    location, average_age DESC;

-- 75. USE NTILE(5) to GROUP college_degree_percentage INTO quintiles.
WITH quintiles AS (
    SELECT
        location,
        college_degree_percentage,
        NTILE(5) OVER (PARTITION BY location ORDER BY college_degree_percentage) AS quintile
    FROM
        job_trends
)
SELECT
    location,
    quintile,
    AVG(college_degree_percentage) AS avg_degree_percentage,
    MIN(college_degree_percentage) AS min_percentage,
    MAX(college_degree_percentage) AS max_percentage
FROM
    quintiles
GROUP BY
    location, quintile
ORDER BY
    location, quintile;


-- 76. USE CTE to show locations WITH average unemployment below global average.
WITH location_avg AS (
    SELECT
        location,
        AVG(unemployment_rate) AS avg_unemployment
    FROM
        job_trends
    GROUP BY
        location
),
global_avg AS (
    SELECT AVG(unemployment_rate) AS global_average
    FROM job_trends
)
SELECT
    l.location,
    l.avg_unemployment
FROM
    location_avg l,
    global_avg g
WHERE
    l.avg_unemployment < g.global_average
ORDER BY
    l.avg_unemployment ASC;


-- 77. USE PERCENT_RANK to find median-ranked locations.
WITH ranked_locations AS (
    SELECT
        location,
        AVG(job_postings) AS avg_postings,
        PERCENT_RANK() OVER (ORDER BY AVG(job_postings)) AS percent_rank
    FROM
        job_trends
    GROUP BY
        location
)
SELECT
    location,
    avg_postings,
    percent_rank
FROM
    ranked_locations
WHERE
    percent_rank BETWEEN 0.45 AND 0.55  -- approximately median
ORDER BY
    percent_rank;




-- 78. USE NTILE to GROUP unemployment_rate AND COUNT entries per tile.
WITH unemployment_tiles AS( 
		SELECT location,
			unemployment_rate,
            NTILE(4) OVER(ORDER BY unemployment_rate) AS tile
		FROM job_trends
)
SELECT 
	tile,
    COUNT(*) AS num_entries
    FROM unemployment_tiles
    GROUP BY tile 
    ORDER BY tile;


-- 79. USE CUME_DIST to check distribution of job_postings OVER TIME.
SELECT 
		DATE,
        location,
        job_postings,
        round(cume_dist() OVER (PARTITION BY DATE ORDER BY job_postings),2)AS cumulative_distribution_of_job_postings
        FROM job_trends;

-- 80. USE CTE to show how average_age changed OVER months.    
WITH avg_change AS ( 
			SELECT monthname(DATE) AS month_,
            location,
            average_age

		FROM job_trends

	)
SELECT location,month_, average_age
FROM avg_change
ORDER BY month_;

            
        


