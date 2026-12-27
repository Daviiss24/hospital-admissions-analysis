-- Hospital Admissions Analysis
-- 03_data_cleaning.sql
USE healthcare_analytics;

-- Create a backup before making changes.
-- Run this backup block once. If the backup table already exists,
-- do not insert into it again without first checking its contents.
CREATE TABLE hospital_admissions_backup
LIKE hospital_admissions;

INSERT INTO hospital_admissions_backup
SELECT *
FROM hospital_admissions;

-- STANDARDISATION: standardise text capitalisation.
UPDATE hospital_admissions
SET gender = UPPER(gender)
WHERE admission_id > 0;

UPDATE hospital_admissions
SET diagnosis = UPPER(diagnosis)
WHERE admission_id > 0;

UPDATE hospital_admissions
SET department = UPPER(department)
WHERE admission_id > 0;

UPDATE hospital_admissions
SET outcome = UPPER(outcome)
WHERE admission_id > 0;

-- Standardise abbreviated gender values.
UPDATE hospital_admissions
SET gender = 'MALE'
WHERE gender = 'M'
  AND admission_id > 0;

UPDATE hospital_admissions
SET gender = 'FEMALE'
WHERE gender = 'F'
  AND admission_id > 0;

-- Standardise department naming.
UPDATE hospital_admissions
SET department = 'GENERAL MEDICINE'
WHERE department = 'GEN MEDICINE'
  AND admission_id > 0;

-- Correct the identified diagnosis spelling variation.
UPDATE hospital_admissions
SET diagnosis = 'HYPERTENSION'
WHERE diagnosis = 'HYPERTENSON'
  AND admission_id > 0;

-- VALIDITY: convert the implausible age to NULL because no reliable
-- replacement value was available.
UPDATE hospital_admissions
SET age = NULL
WHERE admission_id = 1009;

-- Convert the negative length of stay to NULL.
UPDATE hospital_admissions
SET length_of_stay = NULL
WHERE admission_id = 1012;
