WITH skills AS(
  SELECT
    'python' AS skill
  UNION
  ALL
  SELECT
    'sql'
  UNION
  ALL
  SELECT
    'r'
),
skills_array AS (
  SELECT
    ARRAY_AGG(
      skill
      ORDER BY
        skill
    ) AS skills
  FROM
    skills
)
SELECT
  skills [1] AS first_skill,
  skills [2] AS second_skill,
  skills [3] AS third_skill
FROM
  skills_array;

SELECT
  { skill: 'python',
  type: 'programming' } AS skill_stuct;

WITH skill_struct AS (
  SELECT
    STRUCT_PACK(
      skill := 'python',
      type := 'programming'
    ) AS s
)
SELECT
  s.skill,
  s.type
FROM
  skill_struct;

WITH skill_table AS (
  SELECT
    'python' AS skillS,
    'programming' AS types
  UNION
  ALL
  SELECT
    'sql',
    'query language'
  UNION
  ALL
  SELECT
    'r',
    'programming'
)
SELECT
  STRUCT_PACK(skill := skills, type := types)
FROM
  skill_table;

SELECT
  [
  {
    skill: 'python', type: 'programming'
  },
  {
    skill: 'sql', type: 'query'
  }
] AS skills_array_of_structure;

WITH skill_table AS (
  SELECT
    'python' AS skillS,
    'programming' AS types
  UNION
  ALL
  SELECT
    'sql',
    'query language'
  UNION
  ALL
  SELECT
    'r',
    'programming'
),
skills_array_struct AS (
  SELECT
    ARRAY_AGG(STRUCT_PACK(skill := skills, type := types)) array_struct
  FROM
    skill_table
)
SELECT
  array_struct [1].skill,
  array_struct [2].type,
  array_struct [3]
FROM
  skills_array_struct;

WITH raw_skill_json AS (
  SELECT
    '{"skills":"python", "type":"programming"}' :: JSON as skill_json
)
SELECT
  STRUCT_PACK(
    skill := json_extract_string(skill_json, '$.skill'),
    type := json_extract_string(skill_json, '$.type')
  )
FROM
  raw_skill_json;

CREATE
OR REPLACE TEMP TABLE job_skills_array AS
SELECT
  jpf.job_id,
  jpf.job_title_short,
  jpf.salary_year_avg,
  ARRAY_AGG(sd.skills) AS skills_array
FROM
  job_postings_fact as jpf
  LEFT JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
  LEFT JOIN skills_dim AS sd ON sd.skill_id = sjd.skill_id
GROUP BY
  ALL;

WITH flat_skills AS (
  SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_array) AS skill
  FROM
    job_skills_array
)
SELECT
  skill,
  MEDIAN(salary_year_avg) AS median_salary
FROM
  flat_skills
GROUP BY
  skill
ORDER BY
  median_salary DESC;

CREATE
OR REPLACE TEMP TABLE job_skills_array_struct AS
SELECT
  jpf.job_id,
  jpf.job_title_short,
  jpf.salary_year_avg,
  ARRAY_AGG(
    STRUCT_PACK(
      skill_type := sd.type,
      skill_nme := sd.skills
    )
  ) as skills_type
FROM
  job_postings_fact as jpf
  LEFT JOIN skills_job_dim AS sjd ON jpf.job_id = sjd.job_id
  LEFT JOIN skills_dim AS sd ON sd.skill_id = sjd.skill_id
GROUP BY
  ALL;

WITH flat_skills AS (
  SELECT
    job_id,
    job_title_short,
    salary_year_avg,
    UNNEST(skills_type).skill_type AS skill_type,
    UNNEST(skills_type).skill_nme AS skill_name
  FROM
    job_skills_array_struct
)
SELECT
  skill_type,
  MEDIAN(salary_year_avg) AS median_salary
FROM
  flat_skills
GROUP BY
  skill_type
ORDER BY
  median_salary DESC;