SELECT
    s.skills AS skills,
    count(s.skills) AS demand_count
FROM
    fact_job_postings AS f
    LEFT OUTER JOIN dim_skills_job AS sj ON f.job_id = sj.job_id
    LEFT OUTER JOIN dim_skills AS s ON sj.skill_id = s.skill_id
WHERE
    lower(job_title) REGEXP "(machine)|(data scien)"
GROUP BY
    skills
ORDER BY
    demand_count DESC
LIMIT
    10;