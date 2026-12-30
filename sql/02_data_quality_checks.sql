
-- MedAxis Healthcare Data Warehouse
-- Script 02: Data quality checks

-- 1. Check duplicate encounter IDs
SELECT
    encounter_id,
    COUNT(*) AS number_of_records
FROM staging.admissions
GROUP BY encounter_id
HAVING COUNT(*) > 1
ORDER BY encounter_id;


-- 2. Count missing discharge dates
SELECT COUNT(*) AS missing_discharge_dates
FROM staging.admissions
WHERE NULLIF(TRIM(discharge_date), '') IS NULL;


-- 3. Count impossible admission and discharge date sequences
SELECT COUNT(*) AS impossible_date_records
FROM staging.admissions
WHERE NULLIF(TRIM(admission_date), '') IS NOT NULL
  AND NULLIF(TRIM(discharge_date), '') IS NOT NULL
  AND TRIM(admission_date)::DATE > TRIM(discharge_date)::DATE;


-- 4. Check the number of unique encounter IDs
SELECT COUNT(DISTINCT encounter_id) AS unique_encounters
FROM staging.admissions;


-- 5. Check the final number of records in the warehouse
SELECT COUNT(*) AS total_encounters
FROM warehouse.fact_encounter;
