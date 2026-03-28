SELECT *
FROM job_postings_fact
WHERE
    job_location = 'Anywhere' AND
    job_title_short = 'Data Analyst' AND
    salary_year_avg is not NULL
ORDER BY
    salary_hour_avg DESC
LIMIT 10;