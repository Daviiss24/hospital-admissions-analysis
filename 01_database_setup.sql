-- Hospital Admissions Analysis
-- 01_database_setup.sql
-- Run this setup script once to create and populate the project database.
-- The dataset is synthetic and contains 24 admission records.

CREATE DATABASE IF NOT EXISTS healthcare_analytics;
USE healthcare_analytics;

CREATE TABLE IF NOT EXISTS hospital_admissions (
    admission_id INT PRIMARY KEY,
    patient_id INT,
    age INT,
    gender VARCHAR(20),
    admission_date DATE,
    diagnosis VARCHAR(50),
    department VARCHAR(50),
    length_of_stay INT,
    outcome VARCHAR(30)
);

-- Run the INSERT statement only once.
-- If the table has already been populated, do not run this block again.

INSERT INTO hospital_admissions
    (admission_id, patient_id, age, gender, admission_date,
     diagnosis, department, length_of_stay, outcome)
VALUES
    (1001, 5001, 35, 'Male', '2026-01-03', 'Malaria', 'General Medicine', 4, 'Discharged'),
    (1002, 5002, 28, 'Female', '2026-01-04', 'Diabetes', 'Endocrinology', 5, 'Discharged'),
    (1003, 5003, 42, 'Male', '2026-01-05', 'Hypertension', 'Cardiology', 3, 'Discharged'),
    (1004, 5004, 31, 'Female', '2026-01-06', 'Malaria', 'General Medicine', 2, 'Discharged'),
    (1005, 5005, 67, 'Female', '2026-01-07', 'hypertension', 'Cardiology', 7, 'Transferred'),
    (1006, 5006, 19, 'F', '2026-01-08', 'Typhoid', 'General Medicine', 3, 'discharged'),
    (1007, 5007, 54, 'Male', '2026-01-09', 'Diabetes', 'Endocrinology', 6, 'Discharged'),
    (1008, 5008, NULL, 'Female', '2026-01-10', 'Malaria', 'General Medicine', 2, 'Discharged'),
    (1009, 5009, 250, 'Male', '2026-01-11', 'Hypertension', 'Cardiology', 4, 'Discharged'),
    (1010, 5010, 45, 'female', '2026-01-12', 'Hypertenson', 'Cardiology', 5, 'Transferred'),
    (1011, 5011, 22, 'Male', '2026-01-13', 'malaria', 'Gen Medicine', 2, 'Discharged'),
    (1012, 5012, 39, 'Female', '2026-01-14', 'Typhoid', 'General Medicine', -1, 'Discharged'),
    (1013, 5013, 61, 'Male', '2026-01-15', NULL, 'Cardiology', 8, 'Died'),
    (1014, 5014, 33, 'Female', '2026-01-16', 'Diabetes', 'Endocrinology', NULL, 'Discharged'),
    (1015, 5015, 27, 'Male', '2026-01-17', 'Malaria', 'General Medicine', 1, NULL),
    (1016, 5001, 35, 'Male', '2026-02-03', 'Malaria', 'General Medicine', 3, 'Discharged'),
    (1017, 5017, 0, 'Female', '2026-02-04', 'Diabetes', 'Endocrinology', 4, 'Discharged'),
    (1018, 5018, 48, 'Male', '2026-02-05', 'Pneumonia', 'Respiratory', 9, 'Transferred'),
    (1019, 5019, 72, 'Female', '2026-02-06', 'Pneumonia', 'Respiratory', 6, 'Discharged'),
    (1020, 5020, 29, 'M', '2026-02-07', 'typhoid', 'General Medicine', 3, 'Discharged'),
    (1021, 5021, 41, 'Male', '2026-02-08', 'Diabetes', 'Endocrinology', 5, 'Discharged'),
    (1022, 5022, 56, 'Female', '2026-02-09', 'Hypertension', 'Cardiology', 7, 'Died'),
    (1023, 5023, 36, 'Male', '2026-02-10', 'Malaria', 'General medicine', 2, 'Discharged'),
    (1024, 5024, 31, 'Female', '2026-02-11', 'Pneumonia', 'Respiratory', 4, 'Discharged');

-- Confirm that the table contains 24 admissions.
SELECT COUNT(*) AS total_admissions
FROM hospital_admissions;
