# 🏥 Healthcare Patient Flow & Patient Experience Analytics

## 📌 Project Overview

This project analyzes healthcare patient flow data to identify operational bottlenecks, understand patient demographics, evaluate admission patterns, and assess factors that may impact patient satisfaction.

The goal is to transform raw healthcare operational data into actionable insights that can support hospital decision-making, improve patient experience, and optimize resource allocation.

---
# 🚀 Skills Demonstrated

- Data Cleaning
- Data Quality Assessment
- Feature Engineering
- Exploratory Data Analysis (EDA)
- SQL Analytics
- Healthcare Analytics
- Dashboard Development
- Data Storytelling
- Business Insight Generation

## 🎯 Business Problem

Healthcare facilities need to answer several critical operational questions:

- When are the busiest patient admission periods?
- Which patient groups experience the longest waiting times?
- Which groups have the highest admission rates?
- Which referral departments create operational bottlenecks?
- Does waiting time influence patient satisfaction?

By answering these questions, hospitals can improve patient flow management and operational efficiency.

---

## 📂 Dataset

### Dataset Name

Healthcare Analytics Patient Flow Data

### Source

https://www.kaggle.com/datasets/hassanjameelqureshi/healthcare-analytics-patient-flow-data

### Dataset Features

| Column | Description |
|----------|-------------|
| Patient Id | Unique patient identifier |
| Patient Admission Date | Date of admission |
| Patient Admission Time | Time of admission |
| Merged | Patient name |
| Patient Gender | Patient gender |
| Patient Age | Patient age |
| Patient Race | Patient race |
| Department Referral | Referred department |
| Patient Admission Flag | Admission status |
| Patient Satisfaction Score | Satisfaction survey score |
| Patient Waittime | Patient waiting time |

---

## 🛠 Tools & Technologies

### Data Processing

- Python
- Pandas
- NumPy

### Data Visualization

- Matplotlib
- Seaborn
- Google Looker Studio

### Database & Querying

- MySQL

### Development Environment

- Google Colab

---

## 🔄 Project Workflow

```text
Raw Dataset
    ↓
Data Understanding
    ↓
Data Quality Assessment
    ↓
Data Cleaning
    ↓
Feature Engineering
    ↓
Exploratory Data Analysis
    ↓
Business Analysis (SQL)
    ↓
Dashboard Development
    ↓
Insights & Recommendations
```

---

# 🧹 Data Cleaning

Several data cleaning procedures were performed:

### Missing Value Assessment

Special attention was given to:

- Department Referral (~58% missing)
- Patient Satisfaction Score (~73% missing)

### Data Standardization

Corrected inconsistent categorical values such as gender labels.

Example:

```text
Femaleemale → Female
```

### Missing Referral Handling

Missing referral values were replaced with:

```text
No Referral
```

### Satisfaction Score Handling

Due to the high percentage of missing values, no imputation was applied.

Analyses involving satisfaction scores were conducted only on available responses.

---

# ⚙️ Feature Engineering

Additional features were created to support business analysis.

| Feature | Purpose |
|----------|----------|
| Admission Datetime | Timestamp creation |
| Admission Hour | Peak hour analysis |
| Admission Day | Day-of-week analysis |
| Admission Month | Trend analysis |
| Age Group | Demographic segmentation |
| Admission Binary | Admission rate calculation |

### Age Group Segmentation

| Age Group | Age Range |
|------------|------------|
| Child | <18 |
| Young Adult | 18–39 |
| Adult | 40–59 |
| Senior | 60+ |

---

# 📊 Exploratory Data Analysis

The following analyses were conducted:

### Patient Demographics

- Age Distribution
- Gender Distribution
- Race Distribution

### Operational Analysis

- Waiting Time Distribution
- Patient Volume Distribution
- Admission Pattern Analysis

### Patient Experience Analysis

- Satisfaction Score Distribution
- Satisfaction vs Waiting Time

---

# 📈 Business Analysis

## Patient Volume Analysis

Questions Answered:

- What are the busiest admission hours?
- What are the busiest days?
- Are there monthly admission trends?

---

## Demographic Analysis

Questions Answered:

- Which age groups visit most frequently?
- What is the gender distribution?
- What is the racial distribution?

---

## Wait Time Analysis

Questions Answered:

- Which age groups wait the longest?
- Which departments have the highest waiting times?
- Are there wait time differences across demographics?

---

## Admission Analysis

Questions Answered:

- Which age groups have the highest admission rates?
- Does admission vary by gender?
- Which referral departments lead to more admissions?

---

## Patient Satisfaction Analysis

Questions Answered:

- Which groups report the highest satisfaction?
- Does longer waiting time reduce satisfaction?

---

# 📊 Dashboard

An interactive dashboard was developed using **Google Looker Studio**.

### Dashboard Link

🔗 https://datastudio.google.com/s/hMOTvQ6jgDg
 
# 🔍 Key Findings
### 1. Overall patient satisfaction is moderate.
The corrected overall average satisfaction score is **4.99 out of 10**, indicating a moderate level of patient satisfaction among patients who provided a satisfaction rating. The corrected calculation excludes NULL satisfaction records from the denominator, providing a more accurate representation of reported patient experience.

### 2. Patient satisfaction varies across referral departments.
Satisfaction differs across referral departments. **Gastroenterology (5.80)** records the highest average satisfaction score, followed by **Neurology (5.28)** and **Cardiology (5.14)**. In contrast, **Renal (4.57)** has the lowest score, followed by **Orthopedics (4.86)**. This indicates that patient experience is not uniform across referral departments.

### 3. Longer waiting time does not appear to directly correspond to lower satisfaction in this dataset.
The Wait Time vs Satisfaction analysis shows that departments with relatively high satisfaction can also have relatively long waiting times. For example, **Neurology** has a satisfaction score of **5.28** despite having one of the higher average wait times, while **Renal** has the lowest satisfaction score (**4.57**) despite having the lowest average wait time among the departments shown. This suggests that waiting time alone may not explain differences in patient satisfaction.

### 4. Admission rate also shows no clear direct relationship with satisfaction.
The Admission Rate vs Satisfaction analysis shows a relatively scattered pattern across departments. **Renal** has the highest admission rate but the lowest satisfaction score, while **Gastroenterology** has the highest satisfaction score despite having an admission rate around the middle of the observed range. This indicates that admission rate alone does not appear to be a strong predictor of satisfaction in this dataset.

### 5. Patient arrivals are distributed across different days and times, with several noticeable peak periods.
The admission heatmap shows that patient arrivals occur throughout the day and across all days of the week, but several periods have relatively high admission volumes. Notable peaks include **Friday around 11 AM, Tuesday around 7 AM, and Friday around 7 PM**. These periods may be relevant for staffing and resource planning.

### 6. Demographic differences in satisfaction are generally moderate.
Satisfaction differences across gender are relatively small, with **Male patients scoring 5.03** and **Female patients 4.96**. Across age groups, **Adults have the highest satisfaction (5.17)** while **Seniors have the lowest (4.77)**. Race groups also show moderate variation, ranging from **4.83 to 5.33**.

### 7. Operational performance should be evaluated using multiple indicators rather than satisfaction alone.
The analysis suggests that patient experience cannot be explained by a single operational metric. Differences in satisfaction should be considered alongside **wait time, admission rate, admission patterns by day and time, department, patient volume, and satisfaction response rate** to obtain a more comprehensive view of patient flow.


# 💡 Recommendations
### 1. Investigate the factors behind lower satisfaction in Renal and Orthopedics.
Renal records the lowest satisfaction score (**4.57**) despite having the lowest average wait time among the departments shown. This suggests that improvement efforts should not focus on waiting time alone. Management should investigate other aspects of the patient journey, such as communication, referral processes, service experience, or department-specific workflow.

### 2. Identify and learn from higher-performing departments.
Gastroenterology, Neurology, and Cardiology show comparatively higher satisfaction scores. Their patient-flow processes and service practices could be reviewed to identify practices that may be applicable to departments with lower satisfaction.

### 3. Use peak admission periods to support staffing and resource planning.
The admission heatmap indicates several periods of relatively high patient arrivals, particularly around **Friday 11 AM, Tuesday 7 AM, and Friday 7 PM**. These patterns can be used as a starting point for reviewing staffing levels, resource allocation, and operational readiness during high-volume periods.

### 4. Do not use waiting time as the sole measure of patient experience.
Because the relationship between wait time and satisfaction is not clearly inverse in the current data, reducing waiting time should be combined with improvements in other aspects of the patient journey. Future analysis could examine whether factors such as service quality, communication, referral efficiency, or department workload provide additional explanations for satisfaction differences.

### 5. Monitor department performance using a combined KPI approach.
Management should evaluate departments using a combination of **average satisfaction, average wait time, admission rate, patient volume, and satisfaction response rate**. A combined view can help distinguish between departments that require patient-experience improvements and those that primarily require operational improvements.

### 6. Pay additional attention to the senior patient group.
Seniors have the lowest average satisfaction among age groups (**4.77**). Further investigation into accessibility, communication, waiting experience, and other stages of the patient journey could help identify opportunities to improve their experience.

### 7. Strengthen satisfaction data collection.
Because satisfaction scores contain NULL values, the analysis should continue to report the **number of satisfaction responses and response rate** alongside the average score. Improving response completeness will make department and demographic comparisons more reliable.


## 📁 Repository Structure

```text
healthcare-patient-flow-analysis/
│
├── data/
│   ├── healthcare_analytics_patient_flow_data.csv
│   └── cleaned_healthcare.csv
│
├── notebooks/
│   └── 01_Data_Understanding.ipynb
│
├── sql/
│   └── healthcare_analytics.sql
│
├── dashboard/
│   └── Patient_Flow_Analysis.pdf
│
├── images/
│   └── Patient_Flow_Analysis.jpg
│
├── README.md
│
└── requirements.txt
```
