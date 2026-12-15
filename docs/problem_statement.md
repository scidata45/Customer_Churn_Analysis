# Problem Statement

## 1. About this project
I am doing 6-months internship project about Customer Churn for a telecom company. A telecom company has many customers and some of them leave .
I will use SQL and Python to identify why they leave the company. Then i will billed a machine learing model that can tell which customers will leave the company in future    

## 2. What is churn and why does it matter?
Churn means a customer stops using the company's service. For example, someone cancel their SIM or internet connection and moves to another company.  it matters because getting a new customer costs more money than keeping the old one. If the company knows in advance who may leave, it can give them a offer or call them. this way company keeps the customer and saves money

## 3. The data
My data is in SQLite database file called churn.db. it has 4 tables:

custmers: basic details, like gender and whether they have a partner
services: what they use like phone internet and tech support
contracts_biiling: how long they have been a customer, which contract they have, how they pay, and how much they pay 
churn_labels: whether the customer left yes or no 

there are 7043 customers, and about 26% of them left. That is roughly 1 in 4 customers. all 4 tables are connected by customer_id.

## 4. What I will find out

1. Which customers are most likely to churn?
2. Does the contract type (month-to-month, one year, two year) affect churn?
3. Which services and payment methods are linked to higher churn?

## 5. What I will deliver
At the end i will deliver the SQL script for analysis ,Jupyter notebook for Cleaning , modeling  and interpretation . A sql table holding each Customer's churn probability.Simple streamlit app showing risk , top customer and key drivers and final report and dashboard to predict how may be next.

<!-- ## 6. How I will measure success

Only about 26% of customers churn, so accuracy alone is misleading. A model that says "nobody churns" would still be 74% accurate. I will use recall and PR-AUC to judge the model, and I will estimate how much revenue is at risk.

## 7. Scope and assumptions

- I will use only the 4 tables in `churn.db`.
- I will treat the data as practice data, not real customer data.
- I will record the reasons for my choices in `DECISIONS.md`.00000000000 -->