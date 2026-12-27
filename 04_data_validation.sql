-- Hospital Admissions Analysis
-- 04_data_validation.sql
USE healthcare_analytics;

-- Confirm that the total number of admissions remains 24.
SELECT COUNT(*) AS total_records
FROM hospital_admissions;

-- Recheck missing values after cleaning.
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

-- Confirm that category values are standardised.
SELECT DISTINCT gender FROM hospital_admissions;
SELECT DISTINCT diagnosis FROM hospital_admissions;
SELECT DISTINCT department FROM hospital_admissions;
SELECT DISTINCT outcome FROM hospital_admissions;

-- Recheck invalid values.
SELECT *
FROM hospital_admissions
WHERE age < 0
   OR age > 120
   OR length_of_stay < 0;

-- Confirm no duplicate admission IDs.
SELECT admission_id, COUNT(*) AS record_count
FROM hospital_admissions
GROUP BY admission_id
HAVING COUNT(*) > 1;

-- Confirm the number of unique patients.
SELECT COUNT(DISTINCT patient_id) AS unique_patients
FROM hospital_admissions;
