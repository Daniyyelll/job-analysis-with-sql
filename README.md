# Job Postings Analysis: Machine Learning & Data Scientist Roles

## 📌 Project Overview

This project showcases **SQL skills** through the design, population, and analysis of a relational database built from raw CSV files.  

The main focus is on analyzing job postings related to **Machine Learning** and **Data Science** roles, with an emphasis on:

- Salary insights
- In-demand skills
- Skills associated with the highest-paying roles

---

## ⚙️ Steps Completed

### 1. Database Creation

- Created a **MySQL database** specifically for job postings data.
- Defined **schemas and tables** with proper constraints:
  - Primary keys
  - Foreign keys
  - Data type selections

```sql
CREATE DATABASE jobs DEFAULT CHARACTER
SET utf8mb4;

USE jobs;

-- Add company dimension table
CREATE TABLE dim_company (
    company_id INT UNSIGNED,
    name VARCHAR(1000),
    link TEXT,
    link_google TEXT,
    thumbnail TEXT,
    CONSTRAINT pk_company PRIMARY KEY (company_id)
);

-- Create fact job postings table
CREATE TABLE fact_job_postings (
    job_id INT UNSIGNED NOT NULL,
    company_id INT UNSIGNED NOT NULL,
    job_title_short VARCHAR(100),
    job_title VARCHAR(255),
    job_location VARCHAR(150),
    job_via TINYTEXT,
    job_schedule_type VARCHAR(100),
    job_work_from_home BOOLEAN,
    search_location VARCHAR(150),
    job_posted_date DATETIME,
    job_no_degree_mention BOOLEAN,
    job_health_insurance BOOLEAN,
    job_country VARCHAR(60),
    salary_rate VARCHAR (20),
    salary_year_avg FLOAT(10, 2),
    salary_hour_avg FLOAT(10, 2),
    CONSTRAINT pk_job_postings PRIMARY KEY (job_id),
    CONSTRAINT fk_company FOREIGN KEY (company_id) REFERENCES dim_company (company_id)
);

-- Add skills dimension table
CREATE TABLE dim_skills (
    skill_id INT UNSIGNED,
    skills VARCHAR(50),
    TYPE VARCHAR(50),
    CONSTRAINT pk_skill PRIMARY KEY (skill_id)
);

-- Add skills job dim table
CREATE TABLE dim_skills_job (
    job_id INT UNSIGNED,
    skill_id INT UNSIGNED,
    CONSTRAINT fk_job FOREIGN KEY (job_id) REFERENCES fact_job_postings (job_id),
    CONSTRAINT fk_skill FOREIGN KEY(skill_id) REFERENCES dim_skills (skill_id)
);
```

- Designed an **ERD (Entity Relationship Diagram)** to represent relationships between facts and dimensions.

![erd](./diagram/diagram.png)

### 2. Data Loading

- Imported job postings data from **CSV files**.
- Used **SQLAlchemy, PyMySQL, and Pandas** to:
  - Load CSVs into dimension tables first (ensuring referential integrity).
  - Populate the fact table with job postings.
- Enforced constraints to guarantee data consistency.

*Data Loading Code can be found in this [notebook](./populating_db.ipynb)*

### 3. Data Analysis with SQL

Three main analysis queries were developed to extract insights:

#### 🔹 Query 1: Top Roles by Salary

- Used **joins**, **regular expressions (REGEXP)**, and **ORDER BY** to filter job postings for *machine learning* and *data science* roles.
- Returned the **top 20 roles** ordered by average yearly salary.  

```sql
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
```

**Output:**

|   job_id | company_name                                | job_title                                       | job_location           | job_schedule_type   |   salary_year_avg | job_posted_date     |
|----------|---------------------------------------------|-------------------------------------------------|------------------------|---------------------|-------------------|---------------------|
|   177779 | East River Electric Power Cooperative, Inc. | Data Scientist                                  | Madison, SD            | Full-time           |            960000 | 2023-05-04 19:06:06 |
|  1008448 | MSP Staffing  LTD                           | Senior Data Scientist                           | Pretoria, South Africa | Full-time           |            890000 | 2023-11-02 10:31:43 |
|    40145 | Selby Jennings                              | Staff Data Scientist/Quant Researcher           | Anywhere               | Full-time           |            550000 | 2023-08-16 16:05:16 |
|  1714768 | Selby Jennings                              | Staff Data Scientist - Business Analytics       | Anywhere               | Full-time           |            525000 | 2023-09-01 19:24:02 |
|   327496 | Glocomms                                    | Senior Data Scientist                           | Anywhere               | Full-time           |            475000 | 2023-01-31 16:03:46 |
|  1495652 | WhatsApp                                    | VP Data Science & Research                      | Menlo Park, CA         | Full-time           |            463500 | 2023-11-08 12:23:39 |
|  1300865 | Netflix                                     | Data Scientist (L5) - Messaging                 | Los Gatos, CA          | Full-time           |            450000 | 2023-08-17 08:04:12 |
|  1455311 | Netflix                                     | Data Scientist (L5) - Member Product            | California City, CA    | Full-time           |            450000 | 2023-12-19 14:03:56 |
|  1023855 | Glocomms                                    | Applied Data Science or Machine Learning Leader | San Francisco, CA      | Full-time           |            425000 | 2023-10-06 18:02:32 |
|   302464 | Algo Capital Group                          | Data Scientist                                  |                        | Full-time           |            375000 | 2023-09-27 13:02:16 |
|   727439 | Blue Cross and Blue Shield of Minnesota     | Director Data Science                           | Eagan, TN              | Full-time           |            375000 | 2023-03-13 06:50:29 |
|   268878 | CACI International                          | Data Scientist SME                              | Liberty, NC            | Full-time           |            375000 | 2023-06-05 10:03:02 |
|   505276 | Rippling                                    | Director of Data Science                        | San Francisco, CA      | Full-time           |            375000 | 2023-04-22 06:02:30 |
|   352262 | PayPal                                      | Director , Data Science                         | Austin, TX             | Full-time           |            375000 | 2023-02-08 06:04:18 |
|   927792 | Big Lots                                    | Director, Data Science & Customer Analytics     | Columbus, OH           | Full-time           |            375000 | 2023-08-17 08:05:43 |
|   917586 | eBay                                        | Sr. Manager, Data Science                       | San Jose, CA           | Full-time           |            375000 | 2023-03-05 07:03:34 |
|   869475 | Algo Capital Group                          | Senior Data Scientist                           |                        | Full-time           |            375000 | 2023-10-09 19:23:59 |
|   661887 | Algo Capital Group                          | Senior Data Scientist                           |                        | Full-time           |            375000 | 2023-10-17 10:02:23 |
|   452344 | Linquest Corporation                        | Data Scientist                                  | Dayton, OH             | Full-time           |            375000 | 2023-04-29 07:05:09 |
|   914534 | Linquest Corporation                        | Data Scientist                                  | San Antonio, TX        | Full-time           |            375000 | 2023-05-11 07:06:10 |

📊 **"Most high-paying Machine learning roles are concentrated in large tech, fintech, and two companies from *FAANG* (Netflix and Whatsapp from Meta), with large gap between the first and the 20th."**

---

#### 🔹 Query 2: Highest Paying Skills

- Used **CTEs**, **joins**, **GROUP BY**, and **ORDER BY** to calculate skill-level salary averages.
- Focused on the **top 100 job postings by average yearly salary**.
- Output showed the **highest-paying skills**, including both tools and programming languages.

```sql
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
```

**Output:**  

| skills       |   average_salary |
|--------------|------------------|
| gitlab       |           890000 |
| seaborn      |           890000 |
| git          |           890000 |
| jupyter      |           890000 |
| linux        |           632500 |
| plotly       |           620000 |
| matplotlib   |           620000 |
| keras        |           605000 |
| github       |           598750 |
| c#           |           525167 |
| docker       |           513333 |
| databricks   |           497500 |
| scikit-learn |           483750 |
| pandas       |           478750 |
| pyspark      |           478000 |

📊 **"Surprisingly, tools such as Git, GitLab, Jupyter, and Seaborn appear among the highest-paying skills. This is probably because these skills are foundational and universally required in senior-level data science and machine learning roles. Since high-paying postings almost always include them, they show up in the top-paying skill set, even though the high salary is driven more by the seniority of the role than the tool itself."**

---

#### 🔹 Query 3: Most In-Demand Skills

- Counted the number of job postings that required each skill.  
- Identified the **top 10 most frequently requested skills**.

```sql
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
```

**Output:**  

| skills     | demand_count |
|------------|--------------|
| python     | 141440       |
| sql        | 91082        |
| r          | 71258        |
| aws        | 34680        |
| sas        | 33544        |
| tableau    | 32151        |
| spark      | 31923        |
| tensorflow | 27585        |
| azure      | 26898        |
| pytorch    | 22728        |

📊 **"Python, SQL, and R, with Python ML frameworks dominate the data science job market, and cloud platforms like AWS and Azure continue to rise in demand."**

---

## 📈 Key Insights

- **Python, SQL, and R** are the most demanded skills across data science job postings.  
- **Top-paying skills** include specialized tools (e.g., GitLab, Seaborn, Jupyter), suggesting that niche expertise commands a premium.  
- High-paying ML and data scientist roles are concentrated in **specific companies and regions**, aligning with industry demand.  

---

## 🛠️ Tech Stack

- **Database**: MySQL  
- **Python Libraries**: Python, Pandas, SQLAlchemy, PyMySQL
- **Schema Design**: ERD + normalization

---

## 📌 Future Steps

- Expand analysis by utilizing statistical experiments and testing.
- Build **dashboards** for interactive exploration.  
