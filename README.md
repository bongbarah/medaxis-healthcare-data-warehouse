
# MedAxis Healthcare Data Warehouse

## Project Overview

This project involves developing a healthcare data warehouse using PostgreSQL. The aim is to organise healthcare information from different source files into a structured database that can support reporting and future analysis.

## Technologies Used

- PostgreSQL
- SQL
- DBeaver
- GitHub

## Database Architecture

The database uses two schemas:

- `staging`: Holds the original imported healthcare data.
- `warehouse`: Holds the structured and transformed data.

The warehouse uses a dimensional model containing four dimension tables and four fact tables.

### Dimension Tables

- `dim_patient`: Patient information.
- `dim_hospital`: Hospital and site information.
- `dim_diagnosis`: Diagnosis codes.
- `dim_date`: Calendar information.

### Fact Tables

- `fact_encounter`: Hospital admission and discharge information.
- `fact_lab_result`: Laboratory results.
- `fact_observation`: Patient observations.
- `fact_medication`: Medication records.

## Final Warehouse Records

| Table | Records |
|---|---:|
| dim_patient | 2,000 |
| dim_hospital | 6 |
| dim_diagnosis | 24 |
| dim_date | 32,878 |
| fact_encounter | 3,687 |
| fact_lab_result | 11,027 |
| fact_observation | 11,972 |
| fact_medication | 8,844 |
| **Total** | **76,438** |

## Data Quality Checks

The project included checks for:

- Duplicate encounter IDs.
- Missing discharge dates.
- Admission dates later than discharge dates.
- Consistency of patient and encounter relationships.
- Missing and inconsistent source information.

Eight duplicate encounter IDs were identified in the admissions data. Fifty records had missing discharge dates, and 19 records had impossible admission and discharge date sequences.

The original staging data was preserved while duplicates and data-quality issues were handled during the warehouse loading process.

## SQL Scripts

The `sql` folder contains:

1. `01_create_warehouse_tables.sql` – Creates the warehouse tables and relationships.
2. `02_data_quality_checks.sql` – Contains the data-quality checking queries.
3. `03_table_row_counts.sql` – Checks the final number of records in each warehouse table.

## Project Outcome

The project produced a PostgreSQL healthcare data warehouse containing eight related tables and 76,438 records. The structure provides a foundation for analysing hospital encounters, patients, diagnoses, laboratory results, observations and medication information.



# MedAxis Project Evidence

This folder contains screenshots showing the development and verification of the healthcare data warehouse.

## Evidence included

1. Entity Relationship Diagram (ERD).
2. Final warehouse table row counts.
3. Duplicate encounter ID checks.
4. Missing discharge date checks.
5. Impossible admission and discharge date checks.
