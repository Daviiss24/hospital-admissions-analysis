-- Hospital Admissions Analysis
-- 05_exploratory_analysis.sql
USE healthcare_analytics;

-- OBJECTIVE 1: Diagnosis distribution.
-- Exclude the admission with a missing diagnosis from the denominator.
SELECT
    diagnosis,
    COUNT(*) AS admission_count
FROM hospital_admissions
WHERE diagnosis IS NOT NULL
GROUP BY diagnosis
ORDER BY admission_count DESC;

-- Percentage of admissions with one of the three most frequent diagnoses.
SELECT
    ROUND(
        100.0 * SUM(
            CASE
                WHEN diagnosis IN ('MALARIA', 'DIABETES', 'HYPERTENSION')
                THEN 1 ELSE 0
            END
        ) / COUNT(diagnosis),
        1
    ) AS top_three_percentage
FROM hospital_admissions;

-- OBJECTIVE 2: Admission volume by department.
SELECT
    department,
    COUNT(*) AS total_admissions
FROM hospital_admissions
GROUP BY department
ORDER BY total_admissions DESC;

-- Further exploration: diagnoses recorded in General Medicine.
SELECT
    diagnosis,
    COUNT(*) AS admission_count
FROM hospital_admissions
WHERE department = 'GENERAL MEDICINE'
GROUP BY diagnosis
ORDER BY admission_count DESC;

-- OBJECTIVE 3A: Age-group distribution.
SELECT
    CASE
        WHEN age IS NULL THEN 'UNKNOWN'
        WHEN age < 18 THEN 'CHILDREN AND ADOLESCENTS'
        WHEN age <= 40 THEN 'YOUNGER ADULTS'
        WHEN age <= 64 THEN 'MIDDLE-AGED ADULTS'
        ELSE 'OLDER ADULTS'
    END AS age_group,
    COUNT(*) AS admission_count
FROM hospital_admissions
GROUP BY age_group
ORDER BY admission_count DESC;

-- OBJECTIVE 3B: Gender distribution and percentage of all admissions.
SELECT
    gender,
    COUNT(*) AS admission_count,
    ROUND(
        100.0 * COUNT(*) /
        (SELECT COUNT(*) FROM hospital_admissions),
        1
    ) AS percentage
FROM hospital_admissions
GROUP BY gender
ORDER BY admission_count DESC;

-- OBJECTIVE 4: Outcomes by department.
SELECT
    department,
    outcome,
    COUNT(*) AS admission_count
FROM hospital_admissions
GROUP BY department, outcome
ORDER BY department, outcome;

-- Outcome percentages within each department.
-- COUNT(outcome) excludes admissions with missing outcomes.
SELECT
    department,
    ROUND(
        100.0 * SUM(CASE WHEN outcome = 'DISCHARGED' THEN 1 ELSE 0 END)
        / COUNT(outcome), 1
    ) AS discharge_percentage,
    ROUND(
        100.0 * SUM(CASE WHEN outcome = 'DIED' THEN 1 ELSE 0 END)
        / COUNT(outcome), 1
    ) AS death_percentage,
    ROUND(
        100.0 * SUM(CASE WHEN outcome = 'TRANSFERRED' THEN 1 ELSE 0 END)
        / COUNT(outcome), 1
    ) AS transfer_percentage
FROM hospital_admissions
GROUP BY department;

-- OBJECTIVE 5: Average length of stay by department.
-- AVG() ignores NULL length-of-stay values.
SELECT
    department,
    COUNT(length_of_stay) AS valid_los_records,
    AVG(length_of_stay) AS average_los
FROM hospital_admissions
GROUP BY department
ORDER BY average_los DESC;
