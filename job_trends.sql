

-- 🔹 Subqueries (20 questions)
-- 1. Find all locations where the job postings are above the average job postings across all locations.
select location
from job_trends
where job_postings >(
					select avg(job_postings)
					from job_trends);
                    
                    
-- 2. List the records where the unemployment rate is higher than the average for that location.
SELECT * 
from job_trends j1 
where unemployment_rate > ( select avg(unemployment_rate)
							from job_trends j2
                            where j1.location = j2.location);



-- 3. Find the location with the highest average job postings using a subquery.
select location
from (select location, avg(job_postings) as average_job_post
		from job_trends
        group by location
        ) as avg_table
where average_job_post = (
							select max(average_job_post)
                            from (select avg(job_postings) as average_job_post
							from job_trends
							group by location
                            ) as inner_avg
);
                            


-- 4. Show the top 5 records with the lowest unemployment rate using a subquery.
select * 
from job_trends
where id in ( select id 
			from job_trends
            order by unemployment_rate asc
            limit 5);

-- 5. List locations that have more job postings than any in 'Chicago'.
select location
from job_trends j1
where job_postings > any(
					select max(job_postings)
					from job_trends
					where location = 'Chicago');
-- 6. Find the average unemployment rate for dates after 2024-01-01.
select avg(unemployment_rate)
from job_trends
where date in(
			select date 
			from job_trends
			where date > '2024-01-01');

-- 7. Select all records where the average_age is greater than the average across all rows.
select * 
from job_trends
where average_age > (
					    select avg(average_age)
                        from job_trends
                        );


-- 8. Find the in-demand skills in locations with below-average unemployment.
select location,avg(unemployment_rate) as avg_unemployment,
		group_concat(distinct in_demand_skills,',') as skills
from job_trends
group by location
having avg(unemployment_rate) < 
								(select avg(unemployment_rate)
                                from job_trends);


-- 9. List job postings where the number is equal to the max postings in the dataset.
select job_postings
from job_trends
where job_postings = (select max(job_postings)
						from job_trends);

-- 10. Show locations where college degree percentage is higher than that in 'New York'.
select *
from job_trends
where college_degree_percentage > any(
									select college_degree_percentage
                                    from job_trends
                                    where location = 'New York');

-- 11. Find the records where the unemployment rate equals the minimum rate in the dataset.
select * 
from job_trends
where unemployment_rate = (select min(unemployment_rate) from job_trends);

-- 12. Find the latest date for each location and return the associated job postings.
select max(date) as latest_date, location
from job_trends
group by location;


select location, date, job_postings
from (
		select *, row_number() over(partition by location order by date desc) as rn
        from job_trends
        ) t
where rn = 1
limit 25;

-- 13. Return all locations whose job_postings exceed the max postings in '2024'.
select *
from job_trends
where job_postings > (
						select max(job_postings)
						from job_trends
						where year(date) > 2024);


-- 14. Find all cities whose average_age is within 5 years of the global average.
select distinct location
from job_trends
where abs(average_age - ( select avg(average_age)
							from job_trends
						)) <=5;


-- 15. Select records from locations that appear more than once.
select * 
from job_trends
where location in(
					select location
					from job_trends
					group by location
					having count(location) > 1);


-- 16. Show the dates where job_postings were above the 90th percentile.
SELECT date
FROM job_trends
WHERE job_postings > (
    SELECT PERCENTILE_CONT(0.9) WITHIN GROUP (ORDER BY job_postings) 
    FROM job_trends
);

with ranked as( 
select date, job_postings,
		ntile(100) over( order by job_postings) as percentile_rank
        from job_trends
        )
select date
from ranked
where percentile_rank> 90;

-- 17. Get all records where the job_postings are in the top 10 across the entire dataset.
select *
from job_trends
order by job_postings desc
limit 10;

SELECT *
FROM job_trends
WHERE job_postings IN (
    SELECT DISTINCT job_postings
    FROM job_trends
    ORDER BY job_postings DESC
    LIMIT 10
);

-- 18. Find records from locations whose total job_postings exceed 10,000.
select * 
from job_trends
where location in(
					select location
					from job_trends
					group by location
					having sum(job_postings) > 10000);





-- 19. List all locations that have ever had an unemployment rate higher than 12%.
with ranked as ( select location,unemployment_rate,
			ntile(100) over (partition by location order by unemployment_rate ) as percentile_rate
            from job_trends
            )
select location
from ranked
where percentile_rate > 12;            


select location
from job_trends
where unemployment_rate > 12;
            

-- 20. Find locations where job_postings are lower than the minimum in 'Houston'.
select location
from job_trends
where job_postings < (
				select min(job_postings)
				from job_trends
				where location = 'Houston');

--  RANK() and DENSE_RANK() (20 questions)
-- 21. Rank each row by unemployment_rate in descending order.
select *,
		rank() over (order by unemployment_rate desc) as ranking_by_dec
        from job_trends;


-- 22. Use DENSE_RANK to rank job_postings for each location.

select *,
		dense_rank() over (partition by location order by job_postings) as rank_by_joB_posting
        from job_trends;
-- 23. Rank locations by average_age.
select avg(average_age),location,
		rank() over(order by avg(average_age) desc) as rank_by_avg_age
        from job_trends
        group by location;

-- 24. Show the top 3 ranked locations per date based on job_postings.
select location, job_postings,
			rank() over (partition by location order by job_postings desc) as rank_by_date
            from job_trends
            limit 3;--   wrong approach
            
select * 
from ( 
		select date, location,job_postings,
        dense_rank() over(partition by date order by job_postings desc) as rank_by_date
        from job_trends
        ) ranked
where rank_by_date <=3;

-- 25. Apply DENSE_RANK over locations based on unemployment_rate per year.
select *,
		dense_rank() over (partition by year(date) order by unemployment_rate asc) as unemployment_rate_by_year
        from job_trends
        ;

-- 26. Rank dates by number of job_postings (global).
select date,
		sum(job_postings) as global_postings,
        rank() over (order by sum(job_postings) desc) as rank_by_date_globally 
from job_trends
group by date
order by rank_by_date_globally;   



-- 27. Get all rows where the rank of college_degree_percentage is <= 5.
select *
from ( 
select *,
		rank() over (order by college_degree_percentage desc) as rank_college
from job_trends
		) ranked_jobs
where rank_college <= 5;



with ranked_jobs as ( 
select * ,
		 dense_rank() over(order by college_degree_percentage desc ) as rank_college
         from job_trends
         )
select * 
from ranked_jobs
where rank_college <=5;
-- 28. Find the lowest ranked location based on job_postings.

with low_ranked as (
		select *,
			dense_rank() over (partition by location order by job_postings desc) as rnk_location_by_job
            from job_trends
            )
select min(rnk_location_by_job), location
from low_ranked
group by location;



-- 29. Compare the outputs of RANK and DENSE_RANK on job_postings.
select job_postings,
		rank() over (order by job_postings) as rnk,
        dense_rank() over (order by job_postings) as densernk
        from job_trends
        ;
        

-- 30. Get the 2nd highest ranked record for each location.
with ranked_location as (
select *,
		dense_rank() over (partition by location order by id desc) rnk_location
        from job_trends
        
)
select * 
from ranked_location
where rnk_location =2;
-- 31. Use RANK to find ties in average_age.
with ranked_ages as (
    select *,
           rank() over (order by average_age) as age_rank
    from job_trends
),
ties as (
    select age_rank
    from ranked_ages
    group by age_rank
    having count(*) > 1
)
select *
from ranked_ages
where age_rank in (select age_rank from ties)
order by age_rank;





-- 32. Rank locations where the unemployment rate is under 8%.
with ranked_location as (
		select *,
				rank() over (partition by location order by unemployment_rate desc) as rnk_unemp_rate
                from job_trends
                )
select * 
from ranked_location
where unemployment_rate < 8;





-- 33. Show RANK of job_postings within each year.

select *, 
		rank() over (partition by year(date) order by job_postings desc) as job_post_within_year
        from job_trends;

-- 34. Show locations that rank in the top 3 for college_degree_percentage.
with ranked_city as(
select *, 
		dense_rank() over(partition by location order by college_degree_percentage desc) as rnk_top_three
        from job_trends
        
        )
select *
from ranked_city
where rnk_top_three <=3; -- it does take the data from the inside city top 3 ranked data

with location_agg as (
		select location ,
        avg(college_degree_percentage) as average_percentage
        from job_trends
        group by location
        ),
ranked_location as (
			select location,
            dense_rank() over (order by average_percentage desc) as ranked_top_three
            from location_agg
            )
select * 
from ranked_location
where ranked_top_three <= 3;

-- 35. DENSE_RANK all entries based on date and location jointly.
select *,
		dense_rank() over (order by date,location) as dense_rnk_date_location
        from job_trends;




-- 36. Rank average_age across locations and find the median rank.
with avg_age as (
		select location,
				avg(average_age) as average
                from job_trends
                group by location
			),
ranked_age as (


select *,
		rank() over(order by average desc) as rnk_age
        from avg_age
        )
select percentile_cont(0.5) within group (order by rnk_age ) as median_rank
from ranked_age;



-- 37. Show difference in rank between job_postings and unemployment_rate per location.
with location_stats as (
    select 
        location,
        sum(job_postings) as total_job_postings,
        avg(unemployment_rate) as avg_unemployment_rate
    from job_trends
    group by location
),
rnk_table as (
    select 
        location,
        cast(rank() over (order by total_job_postings desc) as signed) as job_rnk,
        cast(rank() over (order by avg_unemployment_rate desc) as signed) as unemp_rnk
    from location_stats
)
select 
    location,
    job_rnk,
    unemp_rnk,
    (job_rnk - unemp_rnk) as difference_bet_loc
from rnk_table
order by difference_bet_loc;


-- 38. DENSE_RANK average_age descending and filter top 10.
with ranked as (
		select *, 
			dense_rank() over (order by average_age desc) as top_ten_average
            from job_trends
            )
select * 
from ranked
where top_ten_average <=10
order by top_ten_average,average_age desc;

-- 39. Rank all rows by job_postings descending and fetch 5th ranked.
with job as (
		select *,
			rank() over(order by job_postings desc) as rnk_job
            from job_trends
            )
select * 
from job
where rnk_job = 5;


-- 40. Use both RANK and DENSE_RANK to rank job_postings and compare outputs.
select 
		job_postings,
		rank() over(order by job_postings) as rnk,
        dense_rank() over (order by job_postings) as dense_rnk
from job_trends;

-- 🔹 LEAD() and LAG() (20 questions)
-- 41. Use LEAD to get the next date’s job_postings for each location.

select location, date, job_postings,
			lead(job_postings) over(partition by location order by date) as next_job_postings
		from job_trends;
		

-- 42. Use LAG to get the previous unemployment rate.
select location, unemployment_rate,
		lag(unemployment_rate) over (partition by location order by date) as prev_unempolyment_rate
	from job_trends;

-- 43. Compute the change in job_postings using LEAD and LAG.
select location, date, job_postings,
		lead(job_postings) over (partition by location order by date) next_job_postings,
        lag(job_postings) over(partition by location order by date) as prev_job_postings,
        lead(job_postings) over (partition by location order by date) - job_postings as change_with_next,
        job_postings - lag(job_postings) over (partition by location order by date) as change_with_prev
        
	from job_trends;
    
    
with difference as(
				select location, date, job_postings,
		lead(job_postings) over (partition by location order by date) next_job_postings,
        lag(job_postings) over(partition by location order by date) as prev_job_postings
	from job_trends
    )
select location, date, job_postings,next_job_postings,prev_job_postings,
					next_job_postings - job_postings as change_to_next,
                    job_postings - prev_job_postings as change_to_prev
from difference;
		

-- 44. Compare average_age change over time per location using LAG.

select location, date,average_age,
		lag(average_age) over (partition by location order by date) as prev_age,
        average_age - lag(average_age) over(partition by location order by date) as change_in_average_age
        
from job_trends;
-- 45. Use LEAD to track if unemployment is increasing.
select location, date, unemployment_rate,
		lead(unemployment_rate) over (partition by location order by date) as next_unemployment_age,
        lead(unemployment_rate) over (partition by location order by date) - unemployment_rate as growth_in_rate
	from job_trends;

-- 46. Identify when college_degree_percentage increases using LAG.
SELECT 
    location,
    date,
    college_degree_percentage,
    LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY date) AS prev_degree_percentage,
    college_degree_percentage - LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY date) AS change_in_degree_percentage,

case when college_degree_percentage > LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY date) then "increase"
	when college_degree_percentage < LAG(college_degree_percentage) OVER (PARTITION BY location ORDER BY date) then 'decrease'
    else 'not increase'
end as comparision
from job_trends;

-- 47. Get job_postings difference between two dates using LAG.
SELECT
    location,
    date,
    job_postings,
    LAG(job_postings) OVER (PARTITION BY location ORDER BY date) AS prev_job_postings,
    job_postings - LAG(job_postings) OVER (PARTITION BY location ORDER BY date) AS job_postings_diff
FROM job_trends;



-- 48. Use LEAD to find the next average_age per location.
select location, date, average_age,
		lead(average_age) over (partition by location order by date) as next_average_age
	from job_trends;

-- 49. Find when job_postings dropped using LEAD.
SELECT
    location,
    date,
    job_postings,
    Lead(job_postings) OVER (PARTITION BY location ORDER BY date) AS next_job_postings,
    Lead(job_postings) OVER (PARTITION BY location ORDER BY date) - job_postings as comparision,
    
case when Lead(job_postings) OVER (PARTITION BY location ORDER BY date) < job_postings then 'decreased'
		else 'increased'
	end as comparision_with
from job_trends;



-- 50. Use LAG to calculate backward unemployment rate delta.
SELECT
    location,
    date,
    unemployment_rate,
    LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY date) AS prev_unemployment_rate,
    unemployment_rate - LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY date) AS unemployment_rate_delta
FROM job_trends;

-- 51. Track when a location hits new max job_postings using LAG.
SELECT
    location,
    date,
    job_postings,
    MAX(job_postings) OVER (
        PARTITION BY location 
        ORDER BY date 
        ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
    ) AS prev_max_job_postings,
    CASE
        WHEN job_postings > 
             MAX(job_postings) OVER (
                 PARTITION BY location 
                 ORDER BY date 
                 ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
             )
        THEN 'New Max'
        ELSE 'Not New Max'
    END AS is_new_max
FROM job_trends;


-- 52. Calculate % change in job_postings with LEAD.
SELECT
    location,
    date,
    job_postings,
    LEAD(job_postings) OVER (PARTITION BY location ORDER BY date) AS next_job_postings,
    CASE
        WHEN job_postings = 0 THEN NULL -- avoid division by zero
        ELSE ROUND(
            ((LEAD(job_postings) OVER (PARTITION BY location ORDER BY date) - job_postings) * 100.0) / job_postings,
            2
        )
    END AS pct_change_job_postings
FROM
    job_trends
ORDER BY
    location,
    date;

-- 53. Use LAG to find last in_demand_skills for each location.
select location, date, in_demand_skills,
	lag(in_demand_skills) over(partition by location order by date) as last_in_demand_skills
from job_trends
order by location,date;


-- 54. Check if college_degree_percentage is consistent using LAG.

select location, date, college_degree_percentage,
		lag(college_degree_percentage) over(partition by location order by date) as prev_college_grad,
        college_degree_percentage - lag(college_degree_percentage) over(partition by location order by date) as comparision,
        
case when college_degree_percentage - lag(college_degree_percentage) over(partition by location order by date) = 0 then 'consistent'
	else 'inconsistent'
    end as result
from job_trends;



-- 55. Use LEAD to predict job_postings of next month.
with Monthly_data as (
select location,
		DATE_FORMAT(date, '%Y-%m-01') as month_start,
        sum(job_postings) as total_job_postings
	from job_trends
    group by location,month_start
    )
select 
		location,month_start,total_job_postings,
        lead(total_job_postings) over (partition by location order by month_start ) as next_total_job_postings
	from Monthly_data
    order by location, month_start;



-- 56. Identify trends in unemployment rate using LAG per location.

WITH unemployment_cte AS (
    SELECT
        location,
        date,
        unemployment_rate,
        LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY date) AS prev_unemployment_rate
    FROM
        job_trends
)
SELECT
    location,
    date,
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
    date;

-- 57. Compare skill set changes with LEAD for same location.
SELECT
    location,
    date,
    in_demand_skills,
    LEAD(in_demand_skills) OVER (PARTITION BY location ORDER BY date) AS next_in_demand_skills
FROM
    job_trends
ORDER BY
    location,
    date;




-- 58. Use LAG to get previous date per location.
select location, date,
		lag(date) over (partition by location order by date) as prev_date
	from job_trends;
    
    
-- 59. Show rows where LAG(job_postings) IS NULL.
with null_check as (
select location, job_postings, date,
		lag(job_postings) over(partition by location order by date) as prev_job_postings
        from job_trends
        )
select 
	location,
    date,
    job_postings,
    prev_job_postings
from null_check
        where prev_job_postings is NULL;

-- 60. Combine LAG and LEAD to get 3-day window trend of job_postings.

select location,date,job_postings,
		lag(job_postings) over (partition by location order by date) as prev_postings,
        lead(job_postings) over(partition by location order by date) as next_postings
	from job_trends
    order by 
		location,
        date
    limit 3;
    
    
-- 🔹 CTE + NTILE() + PERCENT_RANK() + CUME_DIST() (20 questions)
-- 61. Use a CTE to get average job_postings per location and filter > 3000.
with avg_table as (
		select avg(job_postings) as avg_job_postings, location
        from job_trends
        group by location
        )
select location,
        avg_job_postings
	from avg_table
    where avg_job_postings < 3000;
    
    
-- 62. Use NTILE(4) to bucket job_postings into quartiles.
select location,
		job_postings,
        Ntile(4) over(partition by location order by job_postings) as quartile
        
	from job_trends;


-- 63. Use PERCENT_RANK() over job_postings per location.
select 
		location,
        job_postings,
        round(percent_rank() over (partition by location order by job_postings),2) as percentile_rank
        
	from job_trends;


-- 64. Use CTE to calculate average college_degree_percentage per year.
with college_data as (
			select year(date) as year,
				avg(college_degree_percentage) as avg_of_degree
		from job_trends
		group by year(date)
        )
select * 
from college_data
order by year;



-- 65. Use CUME_DIST() to find distribution of unemployment_rate.

select location,
		unemployment_rate,
	cume_dist() over (partition by location order by unemployment_rate) as distribution_of_rate
    from job_trends;


-- 66. Use NTILE(10) on average_age to split into deciles.
select 
		location,
        average_age,
        ntile(10) over(partition by location order by average_age) as deciles
        from job_trends;
        

-- 67. Use CTE to show locations with increasing unemployment trend.
WITH trends AS (
    SELECT 
        location,
        date,
        unemployment_rate,
        LAG(unemployment_rate) OVER (PARTITION BY location ORDER BY date) AS prev_rate
    FROM 
        job_trends
)
SELECT 
    location,
    date,
    unemployment_rate,
    prev_rate
FROM 
    trends
WHERE 
    unemployment_rate > prev_rate
ORDER BY 
    location, date;                                                                                                                                                                                                           

-- 68. Use PERCENT_RANK to find top 5% in job_postings.
with ranking as (
select 
		location,
        job_postings,
        percent_rank() over (partition by location order by job_postings) as top_five_percent
	from job_trends
)
select 
		*
from ranking
where 
		top_five_percent >= 0.95
order by location,job_postings desc;


-- 69. Use CTE to filter locations with above-average skills.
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


-- 70. Use CUME_DIST() over job_postings to find high performers.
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


-- 71. Use NTILE to group job_postings and average within each group.
with calculator as (
		select location,
			job_postings,
            ntile(5) over (partition by location order by job_postings) as pentagon
		from job_trends
        )
select location, pentagon,
	avg(job_postings) as average
from calculator
group by location, pentagon
order by location,pentagon;

-- 72. Use CTE to rank skills by popularity.


-- 73. Use PERCENT_RANK per date to identify top performing dates.
WITH ranked_dates AS (
    SELECT
        date,
        location,
        job_postings,
        PERCENT_RANK() OVER (PARTITION BY location ORDER BY job_postings DESC) AS percent_ranking
    FROM
        job_trends
)
SELECT
    date,
    location,
    job_postings,
    percent_ranking
FROM
    ranked_dates
WHERE
    percent_ranking >= 0.95  -- top 5% performing dates
ORDER BY
    location, percent_ranking;


-- 74. Use CUME_DIST on average_age to find senior-heavy entries.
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

-- 75. Use NTILE(5) to group college_degree_percentage into quintiles.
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


-- 76. Use CTE to show locations with average unemployment below global average.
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


-- 77. Use PERCENT_RANK to find median-ranked locations.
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




-- 78. Use NTILE to group unemployment_rate and count entries per tile.
with unemployment_tiles as( 
		select location,
			unemployment_rate,
            ntile(4) over(order by unemployment_rate) as tile
		from job_trends
)
select 
	tile,
    count(*) as num_entries
    from unemployment_tiles
    group by tile 
    order by tile;


-- 79. Use CUME_DIST to check distribution of job_postings over time.
select 
		date,
        location,
        job_postings,
        round(cume_dist() over (partition by date order by job_postings),2)as cumulative_distribution_of_job_postings
        from job_trends;

-- 80. Use CTE to show how average_age changed over months.    
with avg_change as ( 
			select monthname(date) as month_,
            location,
            average_age

		from job_trends

	)
select location,month_, average_age
from avg_change
order by month_;

            
        


