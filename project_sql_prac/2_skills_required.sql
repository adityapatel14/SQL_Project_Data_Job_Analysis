SELECT
    jp.job_title_short,
    sd.skills,
    jp.salary_year_avg
from job_postings_fact jp
INNER JOIN skills_job_dim sj
    ON jp.job_id = sj.job_id
INNER JOIN skills_dim sd 
    ON sj.skill_id = sd.skill_id
WHERE
    job_title_short = 'Data Analyst' AND 
    job_location = 'Anywhere' AND 
    salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT 10;