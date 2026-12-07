# HR Analytics Project | MySQL + Power BI

## 1. Project Overview

This project analyzes employee data to understand workforce composition, employee distribution, hiring and termination trends, employee tenure, and department-level termination patterns.

I used **MySQL** to clean and analyze the HR dataset and **Microsoft Power BI** to build a four-page interactive dashboard. The goal is to turn employee data into useful information that HR teams and business leaders can use when reviewing workforce structure and employee exits.

## 2. Business Problem

Organizations need a clear understanding of their workforce to make informed HR and operational decisions. However, employee data is often spread across multiple fields such as department, job title, age, gender, race, work location, hire date, and termination date.

Without a consolidated view, HR stakeholders may find it difficult to:

- Understand the demographic composition of the workforce.
- Identify departments with comparatively high employee termination rates.
- Compare headquarters and remote workforce distribution.
- Monitor hiring and termination patterns over time.
- Understand how long employees typically stay with the organization.
- Identify workforce segments that may need further investigation.

**Core Business Question:**

How can HR data be transformed into clear workforce insights that support better workforce planning and employee-retention decisions?

## 3. Project Objectives

- Clean and prepare the raw HR dataset using SQL.
- Analyze employee demographics by gender, race, and age group.
- Understand employee distribution by department and work location.
- Examine employee hiring and termination trends.
- Calculate average tenure for employees who have left the organization.
- Compare termination rates across departments and demographic groups.
- Present the analysis in an easy-to-understand Power BI dashboard.

## 4. Dataset Description

The project uses an HR dataset containing **22,214 records and 13 columns**.

The dataset includes:

| Column | Description |
|---|---|
| `id` | Employee identifier |
| `first_name` | Employee first name |
| `last_name` | Employee last name |
| `birthdate` | Employee date of birth |
| `gender` | Employee gender |
| `race` | Employee race category |
| `department` | Employee department |
| `jobtitle` | Employee job title |
| `location` | Work arrangement/location category |
| `hire_date` | Employee joining date |
| `termdate` | Employee termination date |
| `location_city` | Work location city |
| `location_state` | Work location state |

**Data Privacy Note:** Before making this repository public, confirm that the dataset is permitted for public sharing. It contains names and employee identifiers. If the data is not explicitly public or synthetic, remove or anonymize personal identifiers before uploading it.

## 5. Tools and Technologies

- **MySQL:** Data cleaning, transformation, aggregation, and analysis.
- **Microsoft Power BI:** Dashboard development and data visualization.
- **CSV:** Source data format.

## 6. Solution Approach

### Step 1: Data Cleaning and Preparation — MySQL

I used SQL to prepare the dataset for analysis.

Key data preparation activities:

- Created the `project_hr` database.
- Imported the HR dataset into the `hr` table.
- Renamed the employee ID column to `emp_id`.
- Standardized the `birthdate` and `hire_date` fields.
- Converted date fields from text to date data types.
- Converted termination date values and handled empty termination dates as `NULL`.
- Created an `age` column using the date of birth.

### Step 2: Exploratory Data Analysis — MySQL

I wrote SQL queries to investigate:

- Gender distribution.
- Race distribution.
- Employee age groups.
- Headquarters and remote employee distribution.
- Average tenure of terminated employees.
- Gender distribution across departments and job titles.
- Department-wise termination rates.
- Employee distribution by state and city.
- Yearly hiring and termination activity.
- Average tenure by department.

### Step 3: Dashboard Development — Power BI

I created a four-page Power BI dashboard to present the analysis.

| Dashboard Page | Analysis | Visuals |
|---|---|---|
| Page 1 — Workforce Distribution | State-wise and department-wise employee distribution | Map and Treemap |
| Page 2 — Employee Demographics | Gender, work location, age group, department vs. age, and race distribution | Column Charts, Pie Chart, and Clustered Column Chart |
| Page 3 — Workforce Trends | Yearly change percentage and average tenure by department | Line Chart and Horizontal Bar Chart |
| Page 4 — Termination Analysis | Termination rate by gender, age, department, year, and race | Column Charts and Line Charts |

## 7. Key Observations from the Analysis

The following observations are based on the dashboard and the supplied dataset. Employee counts below use records with a blank termination date, consistent with the active-employee filter used in the SQL analysis.

### 7.1 Workforce Composition

- The dataset contains **22,214 employee records**.
- The active-employee view contains **18,285 employees**.
- The active workforce consists of:
  - Male: **9,328**
  - Female: **8,455**
  - Non-Conforming: **502**
- Male employees form the largest gender group in the active-employee view.

### 7.2 Work Location Distribution

- Headquarters employees: **13,710 (approximately 74.98%)**
- Remote employees: **4,575 (approximately 25.02%)**
- Most employees in the active-employee view work at headquarters.

### 7.3 Department Distribution

- Engineering has the largest active workforce, with approximately **5,501 employees**.
- Accounting is the second-largest department, with approximately **2,747 employees**.
- Auditing has a comparatively small workforce.
- Workforce size varies considerably across departments.

### 7.4 Age Group Distribution

- The largest employee groups are concentrated in the **25–34, 35–44, and 45–54** age ranges.
- The 18–24 and 55–64 groups are smaller in comparison.
- This indicates that the active workforce is concentrated mainly in the middle age groups represented in the dashboard.

### 7.5 Race Distribution

The largest group in the active-employee view is White employees, with **5,214 employees**.

Other sizeable groups include:

- Two or More Races: **2,989**
- Black or African American: **2,983**
- Asian: **2,936**
- Hispanic or Latino: **2,074**

The remaining categories have smaller employee counts.

### 7.6 Termination Analysis

- The dashboard compares termination rates across gender groups.
- The displayed gender-level termination rates are approximately **9.9%–10.9%**.
- Termination rates vary across age groups.
- Department-level termination rates are not identical, indicating that employee exits should be reviewed at department level rather than only at company level.
- The dashboard also compares termination patterns across race categories.

These comparisons describe patterns in the dataset. They do not establish why employees leave or prove that demographic characteristics cause termination.

### 7.7 Employee Tenure

- Average tenure varies across departments.
- The dashboard displays department-level average tenure values of approximately **6–8 years** for employees included in the termination-tenure analysis.
- This metric can help HR teams compare employee tenure patterns across departments.

## 8. Business Recommendations and Proposed Solutions

Based on the patterns shown in the dashboard, I recommend the following actions for HR stakeholders.

### 8.1 Review Department-Level Termination Patterns

**Observation:** Termination rates differ across departments.

**Proposed Solution:**

- Review departments with higher termination rates.
- Conduct exit interviews and analyze employee feedback.
- Compare workload, management practices, career development opportunities, and compensation using additional HR data.
- Track department-level termination rates regularly.

**Expected Business Value:** Helps HR identify where further retention investigation may be useful.

### 8.2 Strengthen Employee Retention Analysis

**Observation:** The dashboard shows differences in termination rates across employee groups.

**Proposed Solution:**

- Analyze exit-interview feedback and employee engagement survey results.
- Compare voluntary and involuntary exits, if the data is available.
- Review retention patterns by tenure, job role, department, and location.
- Avoid making decisions based only on demographic categories.

**Expected Business Value:** Supports evidence-based retention initiatives and more informed HR decisions.

### 8.3 Review Workforce Planning by Department

**Observation:** Engineering and Accounting have larger active workforces than several other departments.

**Proposed Solution:**

- Monitor headcount and hiring requirements by department.
- Compare current staffing levels with business demand.
- Review workload distribution and critical job roles.
- Plan recruitment based on future skill and capacity requirements.

**Expected Business Value:** Supports better workforce allocation and recruitment planning.

### 8.4 Evaluate Remote and Headquarters Workforce Needs

**Observation:** Approximately 75% of active employees are in headquarters and 25% are remote.

**Proposed Solution:**

- Compare productivity, engagement, retention, and performance indicators across work arrangements, where reliable data is available.
- Review whether each department has the right balance of on-site and remote staffing.
- Use employee feedback to identify workplace support requirements.

**Expected Business Value:** Helps HR evaluate work arrangements using measurable evidence.

### 8.5 Monitor Employee Tenure

**Observation:** Average tenure differs across departments.

**Proposed Solution:**

- Track average and median tenure by department.
- Identify departments where employees tend to leave earlier.
- Review onboarding, training, career progression, and internal mobility.
- Compare tenure patterns over time.

**Expected Business Value:** Helps HR identify opportunities to improve the employee experience and long-term retention.

## 9. Important Analytical Limitations

- The dashboard shows associations and patterns; it does not establish the causes of employee termination.
- The dataset does not include exit reasons, performance ratings, salary, engagement scores, or manager feedback. Therefore, the project cannot determine why employees leave.
- The active-employee SQL analysis uses `termdate IS NULL`. Records with future termination dates are therefore not treated as active by that filter, even if the termination date is later than the analysis date. A consistent reporting-date rule should be defined before publishing final headcount figures.
- The age column in the SQL script uses `CURDATE()`. This means age values can change over time. A fixed reporting date is preferable for reproducible analysis.
- The age-group SQL conditions should be checked to ensure that age 54 is not included in two groups. For non-overlapping groups, use 45–54 and 55–64.
- The yearly analysis should be interpreted carefully. The SQL calculation `terminations / hires * 100` is a termination-to-hire ratio, not the percentage change in total employee headcount.
- Department termination rates should be defined consistently, including the reporting date and denominator, before being used for management decisions.

## 10. Conclusion

This project demonstrates how SQL and Power BI can be used together to convert raw HR data into structured workforce analysis.

By cleaning the dataset, writing analytical SQL queries, and building a four-page Power BI dashboard, I explored employee demographics, department distribution, work locations, hiring and termination patterns, and employee tenure.

The analysis provides HR stakeholders with a consolidated view of workforce composition and highlights areas that may require deeper investigation, particularly department-level termination patterns and employee retention.

The next step would be to combine this analysis with additional information such as exit reasons, employee engagement, salary, and performance data to develop more actionable HR recommendations.

## 11. Skills Demonstrated

- SQL data cleaning and transformation
- MySQL querying and aggregation
- Exploratory data analysis
- HR metrics and workforce analysis
- Power BI dashboard development
- Data visualization
- Business problem-solving
- Translating data observations into business recommendations

## 12. Repository Structure

```text
hr-analytics-sql-powerbi/
│
├── README.md
│
├── data/
│   └── Human Resources.csv
│
├── sql/
│   └── hr_analytics.sql
│
└── dashboard/
    ├── HR_Analytics_Dashboard.pbix
    └── screenshots/
        ├── page-1-state-and-department-distribution.webp
        ├── page-2-workforce-demographics.webp
        ├── page-3-workforce-trends-and-tenure.webp
        └── page-4-termination-analysis.webp
```

## Author

**Biswajit Patra**  
MBA — Business Analytics

**Project:** HR Analytics Dashboard  
**Tools:** MySQL | Power BI
