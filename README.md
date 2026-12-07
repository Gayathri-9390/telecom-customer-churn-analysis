# Telecom Customer Churn & Retention Analytics

An end-to-end data analytics project that analyzes telecom customer churn, identifies high-risk customer segments, and uncovers factors influencing customer retention using Python, SQL, SQLite, and Power BI.

## Project Overview

Customer churn is a major challenge for telecommunications companies. Understanding why customers leave helps businesses improve customer satisfaction, strengthen retention strategies, and protect recurring revenue.

This project analyzes customer demographics, services, contract types, payment methods, tenure, and monthly charges to identify important churn patterns and revenue at risk.

## Objectives

- Analyze overall customer churn rate.
- Identify contract types with the highest churn.
- Understand the relationship between customer tenure and churn.
- Analyze churn across internet services and payment methods.
- Examine the impact of Tech Support and Online Security.
- Identify high-risk customer segments.
- Estimate monthly revenue at risk.
- Build an interactive Power BI dashboard.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data cleaning and exploratory data analysis |
| Pandas, NumPy | Data manipulation |
| Matplotlib, Seaborn | Data visualization |
| SQL | Business analysis and querying |
| SQLite | Database management |
| Power BI | Interactive dashboard development |
| Jupyter Notebook | Python analysis environment |
| Git & GitHub | Version control and project hosting |

## Project Structure

```text
Telecom-Customer-Churn-Data-Analysis/
│
├── Data/
│   ├── customer_churn_raw.csv
│   └── customer_churn_cleaned.csv
│
├── Docs_and_Architecture/
│   ├── Customer_Churn_Insights_Report.docx
│   ├── Star schema.png
│   └── star schema.mwb
│
├── PowerBI_Dashboard/
│   ├── Customer_Churn_Analysis.pbix
│   └── Customer_Churn_Analysis.pdf
│
├── Python_EDA/
│   ├── Customer Churn EDA Analysis.ipynb
│   └── customer_churn_cleaned.csv
│
├── SQL_Scripts/
│   ├── 01_staging.sql
│   ├── 02_star_schema.sql
│   ├── 02_star_schema_sqlite.sql
│   ├── 03_validation.sql
│   ├── 04_business_questions.sql
│   ├── 04_business_questions_sqlite.sql
│   ├── Customer_Churn_Analysis.sql
│   └── Output Screenshots/
│
├── setup_telecom_db.py
├── load_telecom_data.py
├── run_business_questions.py
├── .gitignore
└── README.md
```

## Project Workflow

### 1. Data Cleaning & Preparation – Python

- Loaded the raw telecom customer dataset.
- Inspected missing values and data types.
- Cleaned and prepared customer records.
- Generated the cleaned dataset for further analysis.

### 2. Exploratory Data Analysis – Python

Performed exploratory analysis to understand:

- Customer demographics.
- Contract types.
- Customer tenure.
- Internet services.
- Payment methods.
- Monthly charges and churn distribution.

### 3. Database Design – SQL

Designed a relational star schema consisting of:

- `dim_customer`
- `dim_contract`
- `dim_service`
- `dim_payment`
- `fact_churn`

Loaded the cleaned customer data into SQLite and validated the database tables.

### 4. SQL Business Analysis

Executed business queries to investigate:

1. Overall customer churn rate.
2. Churn by contract type.
3. Churn by customer tenure.
4. Churn by internet service.
5. Churn by payment method.
6. Impact of Tech Support on churn.
7. Impact of Online Security on churn.
8. Average monthly charges by churn status.
9. High-risk customer segments.

### 5. Power BI Dashboard

Developed an interactive dashboard with two pages:

**Page 1 – Executive Overview**
- Total Customers
- Churned Customers
- Churn Rate
- Monthly Revenue
- Revenue at Risk
- Churn by Contract Type
- Churn by Tenure Group
- Churn by Internet Service
- Churn by Payment Method
- Customer Demographics

**Page 2 – Risk & Retention**
- High-Risk Customer Segments
- High-Value Customers with Churn
- New Customer Churn
- Tech Support Impact
- Online Security Impact
- Revenue at Risk Analysis

## Key Business Findings

| Metric | Result |
|---|---:|
| Total Customers | 7,043 |
| Churned Customers | 1,869 |
| Overall Churn Rate | 26.54% |
| Total Monthly Revenue | $456.11K |
| Revenue at Risk | $139.09K |
| Revenue at Risk as % of Monthly Revenue | 30.49% |

### Important Insights

**1. Contract Type**

Month-to-month customers have the highest churn rate at 42.71%, compared with 11.27% for one-year contracts and 2.83% for two-year contracts.

**2. Customer Tenure**

Customers with 0–12 months of tenure have a churn rate of 47.44%, making early customer retention an important business priority.

**3. Payment Method**

Customers using electronic checks have the highest churn rate at 45.29%.

**4. Internet Service**

Fiber optic customers have a churn rate of 41.89%.

**5. Customer Support**

Customers without Tech Support have a churn rate of 41.64%, compared with 15.17% among customers with Tech Support.

**6. Online Security**

Customers without Online Security have a churn rate of 41.77%, compared with 14.61% among customers with Online Security.

**7. Revenue Impact**

Churned customers have average monthly charges of $74.42, compared with $61.27 for retained customers.

**8. High-Risk Segment**

The combination of month-to-month contracts, 0–12 months of tenure, and fiber optic internet has a churn rate of 70.20% among 916 customers.

## Business Recommendations

- Introduce targeted retention offers for month-to-month customers.
- Improve onboarding and engagement during the first 12 months.
- Investigate customer concerns related to electronic check payments.
- Improve customer support and online security service adoption.
- Develop targeted retention strategies for high-risk fiber optic customers.
- Monitor revenue at risk through regular business intelligence reporting.

*These findings show associations between customer characteristics and churn; they do not establish causation.*

## How to Run the Project

### Prerequisites

- Python 3.x
- Jupyter Notebook
- SQLite
- Power BI Desktop

### Step 1: Clone the repository

```bash
git clone https://github.com/Gayathri-9390/telecom-customer-churn-analysis.git
cd telecom-customer-churn-analysis
```

### Step 2: Install Python libraries

```bash
pip install pandas numpy matplotlib seaborn jupyter
```

### Step 3: Create the SQLite database

```bash
python setup_telecom_db.py
```

### Step 4: Load the cleaned dataset

```bash
python load_telecom_data.py
```

### Step 5: Execute SQL business questions

```bash
python run_business_questions.py
```

### Step 6: Explore the Python notebook

Open:

`Python_EDA/Customer Churn EDA Analysis.ipynb`

### Step 7: Open the Power BI dashboard

Open:

`PowerBI_Dashboard/Customer_Churn_Analysis.pbix`

## Project Deliverables

- Cleaned customer dataset.
- Python EDA notebook.
- SQL scripts and database schema.
- SQLite database setup and execution scripts.
- Power BI interactive dashboard.
- PDF dashboard export.
- Customer churn insights report.

## Author

**Gayathri Kadiyala**

GitHub: https://github.com/Gayathri-9390

LinkedIn: https://linkedin.com/in/gayathrikadiyala/

---
*This project was developed for practical learning and portfolio demonstration of data analytics, SQL business analysis, Python EDA, and Power BI reporting.*
