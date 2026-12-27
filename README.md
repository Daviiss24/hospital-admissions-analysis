# Hospital Admissions Analysis

## Project Overview

This project uses MySQL to analyse a synthetic hospital admissions dataset, demonstrating an end-to-end healthcare data analytics workflow, from raw data auditing and cleaning to exploratory analysis and interpretation of findings.

The analysis focuses on admission patterns, departmental utilisation, patient demographics, clinical outcomes and length of hospital stay.

## Tools and Technologies

- MySQL
- MySQL Workbench
- GitHub

## Dataset

The synthetic dataset contains:

- 24 hospital admission records
- 23 unique patients
- 9 variables
- 4 hospital departments
- 5 recorded diagnostic categories

Each row represents a hospital admission rather than necessarily a unique patient. One patient had two separate admissions.

### Dataset Variables

| Variable | Description |
|---|---|
| admission_id | Unique identifier for each admission |
| patient_id | Identifier for each patient |
| age | Patient's age at admission |
| gender | Recorded patient gender |
| admission_date | Date of hospital admission |
| diagnosis | Recorded diagnosis |
| department | Hospital department responsible for admission |
| length_of_stay | Duration of admission in days |
| outcome | Recorded admission outcome |

## Analytical Objectives

1. Identify the most frequently recorded diagnoses.
2. Determine which departments recorded the highest admission volumes.
3. Examine admission patterns by age and gender.
4. Analyse admission outcomes across departments.
5. Compare average length of stay across departments.

## Project Workflow

The project followed six stages:

1. **Audit:** Examine completeness, validity, consistency and uniqueness.
2. **Document:** Identify and record data quality issues.
3. **Plan:** Determine appropriate cleaning strategies.
4. **Clean:** Standardise categorical values and address invalid entries.
5. **Validate:** Confirm that the cleaning process resolved identified issues.
6. **Analyse:** Perform exploratory analysis and interpret findings.

## Data Cleaning

The initial audit identified several data quality issues:

- Inconsistent capitalisation.
- Abbreviated and inconsistent categorical values.
- Spelling errors.
- Missing observations.
- Implausible age and length-of-stay values.

Categorical values were standardised using SQL functions and conditional updates.

Invalid numerical values were converted to NULL where reliable replacement values were unavailable. Existing missing values were retained rather than imputed without sufficient justification.

A backup of the original dataset was created before cleaning.

All 24 admission records were retained following data cleaning.

## Key Findings

| Analytical area | Finding |
|---|---|
| Most frequent diagnosis | Malaria — 30.4% of known diagnoses |
| Highest admission volume | General Medicine — 41.7% |
| Largest age group | Younger adults (18–40 years) — 50% |
| Gender distribution | 50% male and 50% female |
| Most common outcome | Discharge — 78.3% of known outcomes |
| Longest average stay | Respiratory — 6.33 days |

### Interpretation

Malaria was the most frequently recorded diagnosis, while General Medicine accounted for the largest proportion of hospital admissions.

Younger adults represented half of all admissions, and male and female admissions were equally distributed.

Cardiology was the only department with recorded deaths, while Respiratory had the longest average length of stay.

These findings describe patterns within the dataset and should not be interpreted as evidence of comparative departmental performance or population-level disease prevalence.

## SQL Skills Demonstrated

- Database and table creation
- Data insertion and manipulation
- Data quality auditing
- NULL handling
- Data standardisation
- Aggregate functions
- GROUP BY and ORDER BY
- CASE expressions
- Conditional aggregation
- Subqueries
- Percentage calculations
- Duplicate and uniqueness checks
- Exploratory data analysis

## Limitations

- Small sample size.
- Synthetic rather than real-world patient data.
- Missing values in selected variables.
- Limited observation period.
- Absence of clinical severity, comorbidity and treatment variables.

These limitations restrict the generalisability of the findings.

## Recommendations

- Investigate departmental workload and resource utilisation.
- Review clinical outcomes using a larger dataset with additional patient-level variables.
- Examine factors associated with longer hospital stays.
- Introduce data validation rules to improve the quality of admission records.
- Extend the observation period to support more robust analysis.

## Conclusion

This project demonstrates the application of MySQL to healthcare data analytics, transforming raw admission records into structured findings concerning hospital utilisation, patient demographics and admission outcomes.

The project also highlights the importance of data quality, appropriate analytical denominators and cautious interpretation of healthcare data.
