
-- MedAxis Healthcare Data Warehouse
-- Script 03: Final warehouse table row counts

SELECT 'dim_patient' AS table_name, COUNT(*) AS total_records
FROM warehouse.dim_patient

UNION ALL

SELECT 'dim_hospital', COUNT(*)
FROM warehouse.dim_hospital

UNION ALL

SELECT 'dim_diagnosis', COUNT(*)
FROM warehouse.dim_diagnosis

UNION ALL

SELECT 'dim_date', COUNT(*)
FROM warehouse.dim_date

UNION ALL

SELECT 'fact_encounter', COUNT(*)
FROM warehouse.fact_encounter

UNION ALL

SELECT 'fact_lab_result', COUNT(*)
FROM warehouse.fact_lab_result

UNION ALL

SELECT 'fact_observation', COUNT(*)
FROM warehouse.fact_observation

UNION ALL

SELECT 'fact_medication', COUNT(*)
FROM warehouse.fact_medication;
