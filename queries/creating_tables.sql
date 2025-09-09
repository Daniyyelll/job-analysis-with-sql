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