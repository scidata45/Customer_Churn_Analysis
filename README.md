# Customer Churn Analysis

A 6-month internship project that uses SQL and Python to understand why telecom customers leave (churn) and to predict which customers are likely to leave next.

Author: Dhanashree Patil
Status: Week 3 of 26 completed (SQL exploration)

## Problem

A telecom company loses revenue when customers leave. Keeping an existing customer costs less than finding a new one. This project aims to:

- find which customers churn and why
- build a model that predicts churn
- show the company which customers are at high risk, so it can act early

See [docs/problem_statement.md](docs/problem_statement.md) for the full problem statement.

## Data

The data is in a SQLite database (`data/churn.db`) with 4 tables, linked by `customer_id`:

| Table | What it holds |
|---|---|
| `customers` | gender, senior citizen, partner, dependents |
| `services` | phone, internet, tech support, streaming and other services |
| `contracts_billing` | tenure, contract type, payment method, charges |
| `churn_labels` | whether the customer churned (Yes or No) |

There are 7,043 customers, and about 26% of them churned.

> Note: this is synthetic (computer-generated) practice data, made to look like the real Telco customer churn data. Results in this project show the method, not real-world facts. The database is created by `sql/02_generate_db.py` using the schema in `sql/01_schema.sql`.

## Project plan

| Phase | Weeks | What happens |
|---|---|---|
| 1. Foundations (SQL) | 1-4 | Setup, database, SQL exploration, advanced SQL |
| 2. SQL features and cleaning | 5-7 | Feature engineering, data quality checks, cleaning in Python |
| 3. EDA | 8-9 | Exploratory analysis, statistical tests, business insights |
| 4. Modeling | 10-15 | Baseline, tree models, XGBoost, class imbalance, tuning, evaluation |
| 5. Interpretation and write-back | 16-17 | Feature importance, SHAP, predictions saved to the database |
| 6. Productionize | 18-20 | Clean code in `src/`, tests, Streamlit dashboard |
| 7. Second project (Olist) | 21-24 | SQL analysis and customer segmentation on a second dataset |
| 8. Reporting | 25-26 | Final report, presentation and handover |

## Folder structure

```
Customer_Churn_Analysis/
├── data/           database and data files (the .db file is not uploaded to Git)
├── docs/           problem statement and other documents
├── notebooks/      Jupyter notebooks (cleaning, EDA, modeling)
├── reports/        final report and presentation
├── sql/            schema, database script and SQL queries
├── src/            Python code for the final pipeline
├── DECISIONS.md    reasons for the choices made in this project
├── requirements.txt
└── README.md
```

## How to run

1. Clone the repository and open the folder.
2. Create and activate a virtual environment:
   ```
   python -m venv venv
   venv\Scripts\activate
   ```
3. Install the packages:
   ```
   pip install -r requirements.txt
   ```
4. Get the database. Either place `churn.db` in the `data/` folder, or create it from the schema and script in `sql/`.

More instructions will be added as the project grows.

## Tools

Python, SQLite, SQL, pandas, scikit-learn, Jupyter, Git and GitHub.


## Week 2: Database and SQL practice

## What I did
- Studied the SQLite database: 4 tables linked by `customer_id`, with primary keys, foreign keys and indexes, plus the `customer_features` view
- Practised filtering, aggregates, `GROUP BY`, `HAVING`, joins, subqueries, CTEs and window functions
- Wrote 17 commented business queries

## Key findings
| Measure | Result |
|---|---|
| Total customers | 7,043 |
| Overall churn rate | 26.0% |
| Churn: month-to-month contract | 43.4% |
| Churn: one-year contract | 8.5% |
| Churn: two-year contract | 1.6% |
| Churn: electronic check | 42.3% |
| Churn: automatic payment methods | about 18% |

## Data note
12 customers have an empty `total_charges` value. These are new customers with zero tenure. I have kept them and will handle them in the cleaning phase.

## Files
- `sql/01_schema.sql`: database schema
- `sql/02_generate_db.py`: creates the synthetic database
- `sql/Business  Questions.sql`: 17 business queries
- `sql/Practice_set_SQLite.sql`: SQL practice queries



## Week 3: SQL exploration

## What I did
- Wrote 18 business queries on churn by contract, tenure, payment method and services, each with its meaning, result and insight
- Practised `JOIN`, `CASE`, `GROUP BY` and `HAVING`
- Checked primary and foreign keys, and practised other constraints and subqueries

## Key findings
| Measure | Result |
|---|---|
| Overall churn rate | 26.0% |
| Churned customers on month-to-month contracts | 91.7% |
| Churn: first 12 months | 52.3% |
| Churn: electronic check | 42.3% |
| Churn: month-to-month with fiber optic | 62.5% |

These results come from synthetic data and show links, not causes.

## Files
- `sql/03_exploration.sql`: business, constraint and subquery queries



## Progress

- [x] Week 1: repository, folder structure, environment
- [x] Week 1: problem statement and README (draft)
- [x] Week 2: database build (schema, keys, indexes, load script)
- [x] Week 2: SQL practice and 17 business queries
- [x] Week 3: SQL exploration (18 business queries)
- [ ] Week 4: advanced SQL (starts 31 December)

## Status: Week 3 of 26 completed (SQL exploration)

## Next
Week 4: advanced SQL, including CTEs, window functions, views, indexes, triggers and stored procedure theory.