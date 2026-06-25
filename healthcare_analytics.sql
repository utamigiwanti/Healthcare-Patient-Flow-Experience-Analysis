-- Importing dataset from python
CREATE DATABASE healthcare_analytics;
USE healthcare_analytics;
SELECT * FROM patient_flow;
DESCRIBE patient_flow;

-- BUSINESS ANALYSIS SQL

-- KPI 1 : TOTAL PATIENTS
SELECT COUNT(*) AS total_patients
FROM patient_flow;

-- KPI 2 : AVERAGE WAIT TIME
SELECT ROUND(AVG(patient_waittime),2) AS avg_wait_time
FROM patient_flow;

-- KPI 3 : ADMISSION RATE
SELECT
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow;

-- KPI 4 : AVERAGE SATISFACTION SCORE
SELECT
ROUND(AVG(patient_satisfaction_score),2)
AS avg_satisfaction_score
FROM patient_flow
WHERE patient_satisfaction_score IS NOT NULL;

-- KPI 5 : SURVEY RESPONSE RATE
SELECT
ROUND(
    SUM(CASE 
        WHEN patient_satisfaction_score IS NOT NULL 
        AND TRIM(patient_satisfaction_score) != '' 
        THEN 1 ELSE 0 
    END) 
    * 100.0 / COUNT(*)
, 2) AS surveysatisfaction_response_rate
FROM patient_flow;

SELECT
ROUND(
    SUM(CASE WHEN patient_race = 'Declined to Identify' THEN 0 ELSE 1 END) 
    * 100.0 / COUNT(*)
, 2) AS surveyrace_response_rate
FROM patient_flow;

-- PATIENT VOLUME ANALYSIS
-- ANALYSIS 1 : Peak Admission Hour
SELECT Admission_Hour,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY Admission_Hour
ORDER BY total_patients DESC;

-- ANALYSIS 2 : Patient Volume by Day
SELECT
Admission_Day,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY Admission_Day
ORDER BY total_patients DESC;

-- ANALYSIS 3 : Patient Volume by Month
SELECT
Admission_Month,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY Admission_Month
ORDER BY total_patients DESC;

-- DEMOGRAPHIC ANALYSIS
-- ANALYSIS 4 : Patient Distribution by Gender
SELECT
patient_gender,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY patient_gender
ORDER BY total_patients DESC;

-- ANALYSIS 5  : Patient Distribution By Age Group
SELECT
Age_Group,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY Age_Group
ORDER BY total_patients DESC;

-- ANALYSIS 6 : Patient Distribution By Race
SELECT
patient_race,
COUNT(*) AS total_patients
FROM patient_flow
GROUP BY patient_race
ORDER BY total_patients DESC;

-- WAIT TIME ANALYSIS
-- ANALYSIS 7 : Average Wait Time by Age Group
SELECT Age_Group,
ROUND(AVG(patient_waittime),2)
AS avg_wait_time
FROM patient_flow
GROUP BY Age_Group
ORDER BY avg_wait_time DESC;

-- ANALYSIS 8 : Average Wait Time by Gender
SELECT patient_gender,
ROUND(AVG(patient_waittime),2)
AS avg_wait_time
FROM patient_flow
GROUP BY patient_gender
ORDER BY avg_wait_time DESC;

-- ANALYSIS 9 : Average Wait Time by Race
SELECT patient_race,
ROUND(AVG(patient_waittime),2)
AS avg_wait_time
FROM patient_flow
GROUP BY patient_race
ORDER BY avg_wait_time DESC;

-- ANALYSIS 10 : Average Wait Time by Referral Department
SELECT department_referral,
ROUND(AVG(patient_waittime),2)
AS avg_wait_time
FROM patient_flow
GROUP BY department_referral
ORDER BY avg_wait_time DESC;

-- ADMISSION ANALYSIS
-- ANALYSIS 11 : Admission Rate by Age Group
SELECT Age_Group,
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow
GROUP BY Age_Group
ORDER BY admission_rate_pct DESC;

-- ANALYSIS 12 : Admission Rate by Gender
SELECT patient_gender,
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow
GROUP BY patient_gender
ORDER BY admission_rate_pct DESC;

-- ANALYSIS 13 : Admission Rate by Race
SELECT patient_race,
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow
GROUP BY patient_race
ORDER BY admission_rate_pct DESC;

-- ANALYSIS 14 : Admission Rate by Referral Department
SELECT department_referral,
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow
GROUP BY department_referral
ORDER BY admission_rate_pct DESC;

-- PATIENT SATISFACTION ANALYSIS
-- ANALYSIS 15 : Satisfaction Score by Age Group
SELECT Age_Group,
ROUND(AVG(patient_satisfaction_score),2)
AS avg_satisfaction
FROM patient_flow
WHERE patient_satisfaction_score IS NOT NULL
GROUP BY Age_Group
ORDER BY avg_satisfaction DESC;

-- ANALYSIS 16 : Satisfaction Score by Gender
SELECT patient_gender,
ROUND(AVG(patient_satisfaction_score),2)
AS avg_satisfaction
FROM patient_flow
WHERE patient_satisfaction_score IS NOT NULL
GROUP BY patient_gender
ORDER BY avg_satisfaction DESC;

-- ANALYSIS 17 : Satisfaction Score by Referral Department
SELECT department_referral,
ROUND(AVG(patient_satisfaction_score),2)
AS avg_satisfaction
FROM patient_flow
WHERE patient_satisfaction_score IS NOT NULL
GROUP BY department_referral
ORDER BY avg_satisfaction DESC;

-- ADVANCED ANALYSIS
-- ANALYSIS 18 : Admission Rate by Age Group and Gender
SELECT
Age_Group,
patient_gender,
ROUND(AVG(Admission_Binary)*100,2)
AS admission_rate_pct
FROM patient_flow
GROUP BY
Age_Group,
patient_gender
ORDER BY admission_rate_pct DESC;

-- ANALYSIS 19 : Wait Time by Age Group and Gender
SELECT
Age_Group,
patient_gender,
ROUND(AVG(patient_waittime),2)
AS avg_wait_time
FROM patient_flow
GROUP BY
Age_Group,
patient_gender
ORDER BY avg_wait_time DESC;

-- ANALYSIS 20 - Referral Utilization
SELECT
department_referral,
COUNT(*) AS total_referrals
FROM patient_flow
GROUP BY department_referral
ORDER BY total_referrals DESC;

SELECT * FROM patient_flow;
