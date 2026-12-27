-- Hospital Admissions Analysis
-- 02_data_audit.sql
USE healthcare_analytics;

-- Inspect the table and records.
DESCRIBE hospital_admissions;
SELECT * FROM hospital_admissions;

-- COMPLETENESS: check missing values in each column.
SELECT
    SUM(admission_id IS NULL) AS missing_admission_id,
    SUM(patient_id IS NULL) AS missing_patient_id,
    SUM(age IS NULL) AS missing_age,
    SUM(gender IS NULL) AS missing_gender,
    SUM(admission_date IS NULL) AS missing_admission_date,
    SUM(diagnosis IS NULL) AS missing_diagnosis,
    SUM(department IS NULL) AS missing_department,
    SUM(length_of_stay IS NULL) AS missing_length_of_stay,
    SUM(outcome IS NULL) AS missing_outcome
FROM hospital_admissions;

-- VALIDITY: inspect potentially implausible ages and invalid stays.
SELECT *
FROM hospital_admissions
WHERE age > 120 OR age < 0;

SELECT *
FROM hospital_admissions
WHERE length_of_stay < 0;

-- CONSISTENCY: inspect distinct category values before standardisation.
SELECT DISTINCT gender FROM hospital_admissions;
SELECT DISTINCT diagnosis FROM hospital_admissions;
SELECT DISTINCT department FROM hospital_admissions;
SELECT DISTINCT outcome FROM hospital_admissions;

-- UNIQUENESS: check duplicate admission identifiers.
SELECT admission_id, COUNT(*) AS record_count
FROM hospital_admissions
GROUP BY admission_id
HAVING COUNT(*) > 1;

-- Patient IDs may repeat because one patient can have multiple admissions.
SELECT patient_id, COUNT(*) AS admission_count
FROM hospital_admissions
GROUP BY patient_id
HAVING COUNT(*) > 1;

-- Confirm total admissions and unique patients.
SELECT COUNT(*) AS total_admissions
FROM hospital_admissions;

SELECT COUNT(DISTINCT patient_id) AS unique_patients
FROM hospital_admissions;
