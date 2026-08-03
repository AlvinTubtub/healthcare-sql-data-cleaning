-- ============================================================
-- Portfolio Project - Data Cleaning.sql
-- Dataset: synthetic_healthcare_dataset_1000_messy.csv
-- Database: MySQL 8+
-- ============================================================

-- STEP 1: Create database
CREATE DATABASE IF NOT EXISTS healthcare_portfolio;
USE healthcare_portfolio;

-- STEP 2: Create raw table
DROP TABLE IF EXISTS healthcare_raw;

CREATE TABLE healthcare_raw (
    patient_id VARCHAR(50),
    gender VARCHAR(50),
    age INT,
    blood_type VARCHAR(20),
    medical_condition VARCHAR(100),
    date_of_admission VARCHAR(50),
    doctor VARCHAR(100),
    hospital VARCHAR(150),
    insurance_provider VARCHAR(100),
    billing_amount DECIMAL(12,2),
    room_number VARCHAR(20),
    admission_type VARCHAR(50),
    discharge_date VARCHAR(50),
    medication VARCHAR(100),
    test_results VARCHAR(50)
);

-- Load using MySQL Workbench:
-- Table Data Import Wizard
-- Select synthetic_healthcare_dataset_1000_messy.csv

-- ============================================================
-- DATA CLEANING
-- ============================================================

-- Create staging table
DROP TABLE IF EXISTS healthcare_staging;
CREATE TABLE healthcare_staging
SELECT * FROM healthcare_raw;

-- View data
SELECT * FROM healthcare_staging;

-- ------------------------------------------------------------
-- 1. Remove exact duplicate rows
-- ------------------------------------------------------------
CREATE TABLE healthcare_dedup AS
SELECT *
FROM (
    SELECT *,
    ROW_NUMBER() OVER(
        PARTITION BY
        patient_id, gender, age, blood_type,
        medical_condition, date_of_admission,
        doctor, hospital,
        insurance_provider,
        billing_amount,
        room_number,
        admission_type,
        discharge_date,
        medication,
        test_results
    ) rn
    FROM healthcare_staging
) t
WHERE rn = 1;

DROP TABLE healthcare_staging;
RENAME TABLE healthcare_dedup TO healthcare_staging;

-- ------------------------------------------------------------
-- 2. Trim whitespace
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET
patient_id = TRIM(patient_id),
gender = TRIM(gender),
blood_type = TRIM(blood_type),
medical_condition = TRIM(medical_condition),
doctor = TRIM(doctor),
hospital = TRIM(hospital),
insurance_provider = TRIM(insurance_provider),
room_number = TRIM(room_number),
admission_type = TRIM(admission_type),
medication = TRIM(medication),
test_results = TRIM(test_results);

-- ------------------------------------------------------------
-- 3. Standardize capitalization
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET
gender = UPPER(gender),
blood_type = UPPER(blood_type),
admission_type = UPPER(admission_type),
test_results = UPPER(test_results);

-- ------------------------------------------------------------
-- 4. Replace placeholder missing values
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET gender=NULL
WHERE gender IN ('','N/A','NULL','UNKNOWN');

UPDATE healthcare_staging
SET medical_condition=NULL
WHERE medical_condition IN ('','N/A','NULL','UNKNOWN');

-- ------------------------------------------------------------
-- 5. Fix negative ages
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET age=NULL
WHERE age < 0;

-- ------------------------------------------------------------
-- 6. Flag unrealistic ages
-- ------------------------------------------------------------
SELECT *
FROM healthcare_staging
WHERE age > 120;

-- ------------------------------------------------------------
-- 7. Convert dates
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET date_of_admission =
DATE_FORMAT(
STR_TO_DATE(date_of_admission,'%Y-%m-%d'),
'%Y-%m-%d')
WHERE STR_TO_DATE(date_of_admission,'%Y-%m-%d') IS NOT NULL;

UPDATE healthcare_staging
SET discharge_date =
DATE_FORMAT(
STR_TO_DATE(discharge_date,'%Y-%m-%d'),
'%Y-%m-%d')
WHERE STR_TO_DATE(discharge_date,'%Y-%m-%d') IS NOT NULL;

-- ------------------------------------------------------------
-- 8. Negative billing amounts
-- ------------------------------------------------------------
UPDATE healthcare_staging
SET billing_amount=NULL
WHERE billing_amount < 0;

-- ------------------------------------------------------------
-- 9. Find remaining NULLs
-- ------------------------------------------------------------
SELECT
SUM(patient_id IS NULL) patient_id,
SUM(gender IS NULL) gender,
SUM(age IS NULL) age,
SUM(billing_amount IS NULL) billing_amount
FROM healthcare_staging;

-- ------------------------------------------------------------
-- 10. Final cleaned dataset preview
-- ------------------------------------------------------------
SELECT *
FROM healthcare_staging
LIMIT 20;

-- ============================================================
-- Useful Analysis Queries
-- ============================================================

-- Average age
SELECT ROUND(AVG(age),2) avg_age
FROM healthcare_staging;

-- Patients by gender
SELECT gender,COUNT(*)
FROM healthcare_staging
GROUP BY gender
ORDER BY 2 DESC;

-- Top medical conditions
SELECT medical_condition,
COUNT(*) patients
FROM healthcare_staging
GROUP BY medical_condition
ORDER BY patients DESC;

-- Highest hospital billing
SELECT hospital,
ROUND(SUM(billing_amount),2) total_billing
FROM healthcare_staging
GROUP BY hospital
ORDER BY total_billing DESC;

-- Insurance providers
SELECT insurance_provider,
COUNT(*) patients
FROM healthcare_staging
GROUP BY insurance_provider
ORDER BY patients DESC;