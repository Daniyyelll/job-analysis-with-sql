WITH cte_top_skills AS (
    WITH CTE_top_salary AS (
        SELECT
            job_id,
            name AS company_name,
            job_title,
            salary_year_avg
        FROM
            fact_job_postings AS fjob
            LEFT OUTER JOIN dim_company AS dcompany ON fjob.company_id = dcompany.company_id
        WHERE
            lower(job_title) REGEXP "(machine)|(data scien)"
            AND salary_year_avg IS NOT NULL
        ORDER BY
            salary_year_avg DESC
        LIMIT
            100
    )
    SELECT
        f.*,
        s.skills
    FROM
        `CTE_top_salary` AS f
        LEFT OUTER JOIN dim_skills_job AS sj ON f.job_id = sj.job_id
        INNER JOIN dim_skills AS s ON sj.skill_id = s.skill_id
)
SELECT
    skills,
    Round(AVG(salary_year_avg), 0) AS average_salary
FROM
    cte_top_skills
GROUP BY
    skills
ORDER BY
    average_salary DESC
LIMIT
    15;