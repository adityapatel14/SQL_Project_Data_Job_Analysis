WITH top_skills as (
    SELECT count(*) AS skill_count,
    sjd.skill_id,
    AVG(salary_year_avg) AS avg_salary
    FROM job_postings_fact jp
    INNER JOIN skills_job_dim sjd
    ON jp.job_id = sjd.job_id
    WHERE
        job_location = 'Anywhere' AND
        job_title_short = 'Data Analyst' AND
        salary_year_avg is not NULL
    GROUP BY skill_id
)
SELECT *,
    sd.skills
FROM top_skills
INNER JOIN skills_dim sd 
ON  sd.skill_id = top_skills.skill_id
ORDER BY top_skills.avg_salary desc
limit 10