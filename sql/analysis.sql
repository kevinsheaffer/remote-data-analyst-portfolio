-- Remote Data Analyst Job Market Mini-Analysis
-- Works in SQLite after importing data/job_postings.csv as job_postings.

-- 1. Preview the dataset.
SELECT *
FROM job_postings
LIMIT 10;

-- 2. Count postings by experience level.
SELECT
  experience_level,
  COUNT(*) AS posting_count,
  ROUND(AVG(min_salary), 0) AS avg_min_salary,
  ROUND(AVG(max_salary), 0) AS avg_max_salary
FROM job_postings
GROUP BY experience_level
ORDER BY avg_min_salary;

-- 3. Count postings by industry.
SELECT
  industry,
  COUNT(*) AS posting_count
FROM job_postings
GROUP BY industry
ORDER BY posting_count DESC, industry;

-- 4. Count BI tools requested.
SELECT
  bi_tool,
  COUNT(*) AS posting_count
FROM job_postings
GROUP BY bi_tool
ORDER BY posting_count DESC;

-- 5. Skill frequency using simple keyword matching.
SELECT 'SQL' AS skill, COUNT(*) AS posting_count
FROM job_postings
WHERE skills LIKE '%SQL%'
UNION ALL
SELECT 'Excel', COUNT(*)
FROM job_postings
WHERE skills LIKE '%Excel%'
UNION ALL
SELECT 'Power BI', COUNT(*)
FROM job_postings
WHERE skills LIKE '%Power BI%'
UNION ALL
SELECT 'Tableau', COUNT(*)
FROM job_postings
WHERE skills LIKE '%Tableau%'
UNION ALL
SELECT 'Python', COUNT(*)
FROM job_postings
WHERE skills LIKE '%Python%'
UNION ALL
SELECT 'Looker', COUNT(*)
FROM job_postings
WHERE skills LIKE '%Looker%'
ORDER BY posting_count DESC;

-- 6. Highest-paying postings by midpoint salary.
SELECT
  job_title,
  company,
  industry,
  experience_level,
  min_salary,
  max_salary,
  ROUND((min_salary + max_salary) / 2.0, 0) AS midpoint_salary,
  skills
FROM job_postings
ORDER BY midpoint_salary DESC
LIMIT 10;

-- 7. Average salary midpoint by BI tool.
SELECT
  bi_tool,
  COUNT(*) AS posting_count,
  ROUND(AVG((min_salary + max_salary) / 2.0), 0) AS avg_midpoint_salary
FROM job_postings
GROUP BY bi_tool
ORDER BY avg_midpoint_salary DESC;

