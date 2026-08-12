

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
    WHERE EXTRACT(MONTH from job_posted_date) = 1;