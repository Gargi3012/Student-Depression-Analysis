# Student Depression Analysis (SQL & Tableau)

This project contains SQL data cleaning scripts and a Tableau workbook to analyze survey data regarding student depression, demographics, academic pressures, and lifestyle choices.

## Table of Contents
- [Project Overview](#project-overview)
- [Directory Structure](#directory-structure)
- [Dataset Details](#dataset-details)
- [SQL Preprocessing & Cleaning](#sql-preprocessing--cleaning)
- [Tableau Visualizations](#tableau-visualizations)
- [How to Set Up the Project](#how-to-set-up-the-project)

---

## Project Overview
The target of this analysis is to identify patterns and correlations between student lifestyle factors (e.g., sleep duration, dietary habits, financial stress) and diagnosed depression rates or suicidal thoughts.

The workflow consists of:
1. **Raw Data Import:** Sourced from `Depression+Student+Dataset.csv`.
2. **Database Transformations (SQL):** Importing, cleaning classifications, and segmenting cohorts (e.g., custom age groups).
3. **Interactive BI Dashboards (Tableau):** Drawing data insights through visual charts.

---

## Directory Structure

| File | Description |
| :--- | :--- |
| `Depression+Student+Dataset.csv` | Raw survey dataset containing responses from 503 students. |
| `SQLQuery1.sql` | SQL script to create the database and standardize Gender fields. |
| `SQLQuery2.sql` | SQL script to categorize student age ranges into demographic cohorts (`Age_group`). |
| `SQLQuery3.sql` | SQL script containing exploratory profiling queries across multiple columns. |
| `SQLQuery4.sql` | SQL script to add primary key indexes and standardize the target `Depression` column values. |
| `Book1.twb` | Tableau workbook file referencing the database for interactive analytics. |

---

## Dataset Details
The dataset (`Depression+Student+Dataset.csv`) contains survey responses from 503 students. The attributes are:

| Attribute | Data Type | Description / Accepted Values |
| :--- | :--- | :--- |
| **Gender** | Categorical | Gender of the student (Male, Female -> converted to M, F) |
| **Age** | Numeric | Student's age (ranges from 18 to 34 years) |
| **Academic Pressure** | Numeric | Self-reported rating of academic pressure (Scale: 1.0 - 5.0) |
| **Study Satisfaction** | Numeric | Rating of satisfaction with current studies (Scale: 1.0 - 5.0) |
| **Sleep Duration** | Categorical | Daily sleep duration range (e.g., Less than 5 hours, 5-6 hours, 7-8 hours, More than 8 hours) |
| **Dietary Habits** | Categorical | Quality of diet habits (Healthy, Moderate, Unhealthy) |
| **Have you ever had suicidal thoughts ?** | Categorical | History of suicidal ideation (Yes, No) |
| **Study Hours** | Numeric | Average daily hours spent studying (0 - 12 hours) |
| **Financial Stress** | Numeric | Self-reported level of financial stress (Scale: 1 - 5) |
| **Family History of Mental Illness** | Categorical | Family history of mental health conditions (Yes, No) |
| **Depression** | Categorical | Target label indicating depression diagnosis (Yes, No) |

---

## SQL Preprocessing & Cleaning

### 1. Database Creation & Standardizing Gender (`SQLQuery1.sql`)
Creates the `[Tableau Project 1]` database and maps Gender values into uniform abbreviations:
- `Female` ➔ `F`
- `Male` ➔ `M`

### 2. Demographic Cohort Segmentation (`SQLQuery2.sql`)
Alters the schema to add a new `Age_group` column, bucketing students for cleaner visualization:
- **A1**: Age 18–24
- **A2**: Age 25–30
- **A3**: Age 31+

### 3. Profiling & Distributive Analysis (`SQLQuery3.sql`)
Executes distributive counts across categorical variables to identify demographic skews and ensure integrity before importing data into Tableau.

### 4. Indexing & Target Column Normalization (`SQLQuery4.sql`)
- Adds an auto-incrementing primary identifier (`Index_Column int identity(1,1)`).
- Normalizes target labels under the `Depression` column by updating values: `'0'` ➔ `'No'` and `'1'` ➔ `'Yes'`.

---

## Tableau Visualizations
The workbook `Book1.twb` connects to the processed data. It serves to analyze:
- **Correlation Dashboards**: Visualizing the overlap between academic pressure vs. study satisfaction and their subsequent correlation to depression rates.
- **Lifestyle & Mental Health**: Assessing how sleep duration and dietary habits impact student well-being.
- **Socio-Economic Factors**: Exploring the relationship between financial stress and family mental health history.

---

## How to Set Up the Project

### Step 1: SQL Server Setup
1. Open your SQL Server Management Studio (SSMS) or any SQL Server client.
2. Run the queries in order:
   - Run `SQLQuery1.sql` to initialize the database and import the table.
   - Run `SQLQuery2.sql` to add age segmentation columns.
   - Run `SQLQuery4.sql` to index and standardize the depression labels.
   - Run `SQLQuery3.sql` to verify the distributions.

### Step 2: Open in Tableau
1. Launch Tableau Desktop.
2. Open `Book1.twb`.
3. If prompted, update the connection properties to point to your local SQL Server instance or link directly to the local `Depression+Student+Dataset.csv` file.
