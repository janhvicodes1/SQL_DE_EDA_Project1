SELECT
  job_title_short,
  salary_hour_avg,
  CASE
    WHEN salary_hour_avg ISNULL THEN 'Missing'
    WHEN salary_hour_avg < 25 THEN 'Low'
    WHEN salary_hour_avg < 50 THEN 'Medium'
    ELSE 'High'
  END AS salary_category
FROM
  job_postings_fact
LIMIT
  10;

WITH title_lower AS (
  SELECT
    job_title,
    LOWER(TRIM(job_title)) AS job_title_clean
  FROM
    job_postings_fact
)
SELECT
  job_title,
  CASE
    WHEN job_title LIKE '%data%'
    AND job_title LIKE '%analyst%' THEN 'Data Analyst'
    WHEN job_title LIKE '%data%'
    AND job_title LIKE '%engineer%' THEN 'Data Engineer'
    WHEN job_title LIKE '%data%'
    AND job_title LIKE '%scientist%' THEN 'Data Scientist'
    ELSE 'Other'
  END AS job_title_category
FROM
  title_lower
ORDER BY
  RANDOM()
LIMIT
  30;

SELECT
  job_title_short,
  COUNT(*) AS total_postings,
  MEDIAN(
    CASE
      WHEN salary_year_avg < 100_000 THEN salary_year_avg
    END
  ) AS median_low_salary,
  MEDIAN(
    CASE
      WHEN salary_year_avg >= 100_000 THEN salary_year_avg
    END
  ) AS median_high_salary
FROM
  job_postings_fact
WHERE
  salary_year_avg IS NOT NULL
GROUP BY
  job_title_short;

WITH salaries AS (
  SELECT
    job_title_short,
    salary_hour_avg,
    salary_year_avg,
    CASE
      WHEN salary_year_avg IS NOT NULL THEN salary_year_avg
      WHEN salary_hour_avg IS NOT NULL THEN salary_hour_avg * 2080
    END AS standardized_salary
  FROM
    job_postings_fact
  WHERE
    salary_year_avg IS NOT NULL
    OR salary_hour_avg IS NOT NULL
)
SELECT
  *,
  CASE
    WHEN standardized_salary < 75_000 THEN 'Low'
    WHEN standardized_salary < 150_000 THEN 'Medium'
    ELSE 'High'
  END AS salary_category
FROM
  salaries
ORDER BY
  standardized_salary ASC
LIMIT
  10;