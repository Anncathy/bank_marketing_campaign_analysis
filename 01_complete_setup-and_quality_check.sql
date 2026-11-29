--DROP SCHEMA IF EXISTS raw CASCADE;
-- 5A. Create the 'raw' schema (folder)
CREATE SCHEMA raw;

-- 5B. Create the 21-column table matching the exact CSV headers
CREATE TABLE raw.bank_marketing (
    age text,
    job text,
    marital text,
    education text,
    "default" text,
    housing text,
    loan text,
    contact text,
    month text,
    day_of_week text,
    duration text,
    campaign text,
    pdays text,
    previous text,
    poutcome text,
    "emp.var.rate" text,
    "cons.price.idx" text,
    "cons.conf.idx" text,
    euribor3m text,
    "nr.employed" text,
    y text
);
-- 5C. Verify all 21 columns exist as 'text' in PostgreSQL's master catalog
SELECT ordinal_position, column_name, data_type
FROM information_schema.columns
WHERE table_schema = 'raw'
  AND table_name = 'bank_marketing'
ORDER BY ordinal_position;

-- 7A. Confirm total contact records (Expected: 41188)
SELECT COUNT(*) AS total_records
FROM raw.bank_marketing;

-- 7B. List all 21 field names in their original order
SELECT ordinal_position, column_name
FROM information_schema.columns
WHERE table_schema = 'raw'
  AND table_name = 'bank_marketing'
ORDER BY ordinal_position;

-- 7C. Preview 15 sample rows to separate categorical labels vs. numeric fields
SELECT *
FROM raw.bank_marketing
LIMIT 15;
-- 8A. Campaign outcome ('y'): Count 'no' (36,548) vs. 'yes' (4,640)
SELECT y, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY y
ORDER BY y;

-- 8B. Job categories: Count each job from largest group to smallest (DESC)
SELECT job, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY job
ORDER BY records DESC;

-- 8C. Contact methods: Compare 'cellular' (26,144) vs. 'telephone' (15,044)
SELECT contact, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY contact;
-- 8D. Months: Check active campaign months (10 months; Jan & Feb are missing)
SELECT month, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY month
ORDER BY month;

-- 8E. Days since previous contact ('pdays'): Notice 999 appears 39,673 times
--     (999 is a placeholder code meaning "never contacted in a prior campaign")
SELECT pdays, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY pdays
ORDER BY pdays;
-- 9A. Count truly empty (NULL) or space-only cells in key fields (Expected: 0)
SELECT
  COUNT(*) FILTER (WHERE age IS NULL OR btrim(age) = '') AS age_empty,
  COUNT(*) FILTER (WHERE job IS NULL OR btrim(job) = '') AS job_empty,
  COUNT(*) FILTER (WHERE education IS NULL OR btrim(education) = '') AS education_empty,
  COUNT(*) FILTER (WHERE y IS NULL OR btrim(y) = '') AS outcome_empty
FROM raw.bank_marketing;

-- 9B. View 'job' alphabetically to confirm 'unknown' is recorded as text (330 rows)
SELECT job, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY job
ORDER BY job;
-- 9A. Count truly empty (NULL) or space-only cells in key fields (Expected: 0)
SELECT
  COUNT(*) FILTER (WHERE age IS NULL OR btrim(age) = '') AS age_empty,
  COUNT(*) FILTER (WHERE job IS NULL OR btrim(job) = '') AS job_empty,
  COUNT(*) FILTER (WHERE education IS NULL OR btrim(education) = '') AS education_empty,
  COUNT(*) FILTER (WHERE y IS NULL OR btrim(y) = '') AS outcome_empty
FROM raw.bank_marketing;

-- 9B. View 'job' alphabetically to confirm 'unknown' is recorded as text (330 rows)
SELECT job, COUNT(*) AS records
FROM raw.bank_marketing
GROUP BY job
ORDER BY job;