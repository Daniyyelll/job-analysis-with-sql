SELECT
    job_id,
    name AS company_name,
    job_title,
    job_location,
    job_schedule_type,
    salary_year_avg,
    job_posted_date
FROM
    fact_job_postings AS fjob
    LEFT OUTER JOIN dim_company AS dcompany ON fjob.company_id = dcompany.company_id
WHERE
    lower(job_title) REGEXP "(machine)|(data scien)"
    AND salary_year_avg IS NOT NULL
ORDER BY
    salary_year_avg DESC
LIMIT
    20;