-- MedAxis Healthcare Data Warehouse
-- Script 01: Create warehouse tables
-- Database: PostgreSQL

CREATE SCHEMA IF NOT EXISTS warehouse;

-- Dimension tables

CREATE TABLE IF NOT EXISTS warehouse.dim_patient (
    patient_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    patient_id VARCHAR(30) NOT NULL UNIQUE,
    date_of_birth DATE,
    gender VARCHAR(30),
    ethnicity VARCHAR(100),
    deprivation_decile INTEGER,
    primary_site VARCHAR(20),
    registration_date DATE,
    postcode_sector VARCHAR(20)
);

CREATE TABLE IF NOT EXISTS warehouse.dim_hospital (
    hospital_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    site_id VARCHAR(20) NOT NULL UNIQUE,
    hospital_name VARCHAR(150) NOT NULL,
    city VARCHAR(100),
    country VARCHAR(100),
    bed_capacity INTEGER,
    hospital_type VARCHAR(50),
    is_acute BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE IF NOT EXISTS warehouse.dim_diagnosis (
    diagnosis_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    diagnosis_code VARCHAR(20) NOT NULL UNIQUE,
    diagnosis_description TEXT
);

CREATE TABLE IF NOT EXISTS warehouse.dim_date (
    date_key INTEGER PRIMARY KEY,
    calendar_date DATE NOT NULL UNIQUE,
    year_number INTEGER NOT NULL,
    quarter_number INTEGER NOT NULL,
    month_number INTEGER NOT NULL,
    month_name VARCHAR(20) NOT NULL,
    day_number INTEGER NOT NULL,
    day_name VARCHAR(20) NOT NULL,
    day_of_week INTEGER NOT NULL,
    is_weekend BOOLEAN NOT NULL
);

-- Fact tables

CREATE TABLE IF NOT EXISTS warehouse.fact_encounter (
    encounter_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    encounter_id VARCHAR(30) NOT NULL UNIQUE,
    patient_key INTEGER NOT NULL REFERENCES warehouse.dim_patient(patient_key),
    hospital_key INTEGER NOT NULL REFERENCES warehouse.dim_hospital(hospital_key),
    diagnosis_key INTEGER REFERENCES warehouse.dim_diagnosis(diagnosis_key),
    admission_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    discharge_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    admission_date DATE NOT NULL,
    discharge_date DATE,
    admission_type VARCHAR(30),
    discharge_destination VARCHAR(100),
    source_los_days INTEGER,
    calculated_los_days INTEGER,
    discharge_delay_flag VARCHAR(20),
    comorbidity_count INTEGER,
    previous_admissions_90_days INTEGER,
    thirty_day_readmission_flag VARCHAR(20),
    ward_code VARCHAR(50),
    data_quality_flag VARCHAR(100),
    secondary_diagnosis_codes TEXT
);

CREATE TABLE IF NOT EXISTS warehouse.fact_lab_result (
    lab_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    lab_id VARCHAR(30) NOT NULL UNIQUE,
    encounter_key INTEGER NOT NULL REFERENCES warehouse.fact_encounter(encounter_key),
    patient_key INTEGER NOT NULL REFERENCES warehouse.dim_patient(patient_key),
    result_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    test_name VARCHAR(150),
    result_value NUMERIC,
    unit VARCHAR(50),
    lab_flag VARCHAR(50),
    result_date DATE
);

CREATE TABLE IF NOT EXISTS warehouse.fact_observation (
    observation_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    obs_id VARCHAR(30) NOT NULL UNIQUE,
    encounter_key INTEGER NOT NULL REFERENCES warehouse.fact_encounter(encounter_key),
    patient_key INTEGER NOT NULL REFERENCES warehouse.dim_patient(patient_key),
    observation_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    observation_type VARCHAR(150),
    observation_value NUMERIC,
    unit VARCHAR(50),
    observation_date DATE
);

CREATE TABLE IF NOT EXISTS warehouse.fact_medication (
    medication_key INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    med_id VARCHAR(30) NOT NULL UNIQUE,
    encounter_key INTEGER NOT NULL REFERENCES warehouse.fact_encounter(encounter_key),
    patient_key INTEGER NOT NULL REFERENCES warehouse.dim_patient(patient_key),
    medication_name VARCHAR(200),
    start_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    end_date_key INTEGER REFERENCES warehouse.dim_date(date_key),
    start_date DATE,
    end_date DATE,
    route VARCHAR(100),
    status VARCHAR(100)
);
