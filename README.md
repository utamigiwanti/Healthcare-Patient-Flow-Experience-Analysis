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

🔗 https://datastudio.google.com/reporting/5430f687-4fdf-4b55-bb1d-b5a7d66255df
 
# 🔍 Key Findings
### 1. Low survey response rate may skew satisfaction results
If response rates are low per department, the average satisfaction scores may not reflect true patient experience. Departments with few responses are more vulnerable to outlier feedback, so scores for small-bubble departments like Renal, Neurology, and Gastroenterology should be interpreted with caution. High-volume departments like “No Referral” likely have more representative data.
### 2. Clear trade-off between satisfaction and wait time
Based on current satisfaction score survey, departments with higher average satisfaction scores tend to have longer patient wait times. Gastroenterology, Neurology, and Physiotherapy score highest on satisfaction ∼1.45-1.76 but also have the longest wait times 35.8-37 min.
### 3. “No Referral” dominates patient volume but has mid-low satisfaction
The “No Referral” bubble is the largest, meaning it handles the most patients. However, its avg satisfaction score is only 1.30 and wait time is 35.2 min. High volume + average experience = biggest impact on overall hospital score.
### 4. High-volume departments are fast but not highly rated
General Practice and Orthopedics also have large bubbles. They process patients quickly ∼35 min wait time with moderate satisfaction 1.38-1.40. Efficiency is good, but patient experience can still be improved.
### 5. Low-volume, high-satisfaction outliers exist
Gastroenterology achieves the highest satisfaction 1.76 with a reasonable wait time 35.8 min, but serves fewer patients. This suggests best practices could be replicated.
### 6. Renal has the lowest satisfaction and low volume
Renal scores lowest at 1.21 with the smallest bubble and short wait time 34.7 min. Low wait time isn’t translating to patient satisfaction, indicating other service factors need review.

# 💡 Recommendations
### 1. Improve and monitor survey response rates by department
Target ≥30% response rate per department as a minimum threshold for reliability. Strategies:Send SMS/WhatsApp survey links at discharge when experience is freshUse QR codes on receipts/bedside cards for instant feedback Train staff to explain “1-minute survey helps us serve you better” to boost participationShow response rate % on the same bubble chart using bubble border thickness or color opacity. Faded bubbles = low confidence
### 2. Weight results or add confidence intervals until response rates improve
While response rates are low, use weighted satisfaction scores based on patient volume, or add error bars/“n=xx” labels to each bubble. This prevents overreacting to scores from departments with only 5-10 responses.
### 3. Prioritize “No Referral” for improvement initiatives
Since this group represents the largest patient base, even small gains in satisfaction here will lift overall hospital metrics. Focus on non-wait-time factors: communication, discharge process, staff courtesy.
### 4. Replicate Gastroenterology’s practices
Benchmark what Gastroenterology does differently to achieve 1.76 satisfaction. Document SOPs, staff training, or patient communication methods and pilot them in high-volume departments like GP and Orthopedics.
### 5. Address wait time in Neurology & Physiotherapy
Patients are satisfied despite 36.5-37 min waits, but long waits cap scalability. Review scheduling, triage, and resource allocation to reduce wait time without dropping satisfaction.
### 6. Investigate root cause for low Renal satisfaction
Short wait time but lowest score suggests issues beyond speed. Conduct patient feedback analysis on staff interaction, clarity of treatment, or facility factors specific to Renal.
### 7. Use the quadrant view to set targets
Set targets to move all departments toward the “bottom-right” quadrant: high satisfaction >1.5 and wait time <36 min. Track progress monthly using the same bubble chart.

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
