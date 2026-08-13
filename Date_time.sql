
<<<<<<< HEAD

=======
--date
SELECT 
    job_posted_date
FROM 
    job_postings_fact
LIMIT 5;
---DATE only date not timestamp
SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date :: DATE AS date
FROM
    job_postings_fact
LIMIT 5;

--- AT TIME ZONE converts timestamp to a different timezone
SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time
FROM
    job_postings_fact
LIMIT 5;    
----EXTRACT function to get month and year from date/time 
>>>>>>> origin/main
SELECT
    job_title_short AS title,
    job_location AS location,
    job_posted_date AT TIME ZONE 'UTC' AT TIME ZONE 'EST' AS date_time,
    EXTRACT(MONTH from job_posted_date) AS date_month,
    EXTRACT(YEAR from job_posted_date) AS date_year
FROM
    job_postings_fact
LIMIT 5;


-- Job posting for January only
CREATE TABLE january_jobs AS
    SELECT *
    FROM job_postings_fact
<<<<<<< HEAD
    WHERE EXTRACT(MONTH from job_posted_date) = 1;
=======
    WHERE EXTRACT(MONTH from job_posted_date) = 1;
-- Job posting for February only
CREATE TABLE february_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 2;

--- Job posting for March only
CREATE TABLE march_jobs AS
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH FROM job_posted_date) = 3;

SELECT *
from january_jobs
LIMIT 5;


---- CASE Expression a way to apply condition
SELECT
    job_title_short AS title,
    job_location AS location,
    CASE
        WHEN job_location ='Anywhere' THEN 'Remote'
        WHEN job_location ='New York, NY' THEN 'Local'
        ELSE 'Onsite'   
    END AS location_category
FROM job_postings_fact;




SELECT
    count(job_id) AS number_of_jobs,
    CASE
        WHEN job_location ='Anywhere' THEN 'Remote'
        WHEN job_location ='New York, NY' THEN 'Local'
        ELSE 'Onsite'   
    END AS location_category
FROM
    job_postings_fact
WHERE
    job_title_short = 'Data Analyst'
GROUP BY 
    location_category;



-- SUBQUERIES and CTEs (Common Table Expressions)
---CTE define a temporary result set that you can references 
WITH january_jobs AS (
    SELECT *
    FROM job_postings_fact
    WHERE EXTRACT(MONTH from job_posted_date) = 1
)
SELECT *
FROM january_jobs
LIMIT 5;

--- SUBQUERY
SELECT 
    company_id,
    name AS company_name
FROM company_dim
WHERE company_id IN
(
    SELECT company_id
    FROM job_postings_fact
    WHERE job_no_degree_mention = TRUE
);

/*finding companies that have the most job openings
-get the total number of job postings per company id
return the total number of jobs with the company name */
WITH company_job_count AS(
    SELECT
        company_id,
        count(*) AS total_jobs
    FROM 
        job_postings_fact
    GROUP BY 
        company_id
)

SELECT 
    company_dim.name AS company_name,
    company_job_count.total_jobs
FROM company_dim
LEFT JOIN company_job_count ON company_job_count.company_id = company_dim.company_id
ORDER BY 
    total_jobs DESC;


--Union/ UNION ALL
SELECT
    job_title_short AS title,
    company_id
    job_location
FROM
    january_jobs

UNION 

SELECT
    job_title_short AS title,
    company_id,
    job_location
FROM
    february_jobs
UNION

SELECT
    job_title_short AS title,
    company_id,
    job_location
FROM
    march_jobs;
>>>>>>> origin/main
