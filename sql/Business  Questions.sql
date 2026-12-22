-- ============================================ --
-- CUSTOMER CHURN ANALYSIS & PREDICTION         --
-- WEEK 2: BUSINESS QUESTIONS                   --
-- ============================================ --

-- Q1. How many customers are in the customers table? --

SELECT COUNT(*) AS total_customers
FROM customers;

-- Result: 7043  --
-- Meaning: Counts all customer records in the customers table. --


-- Q2. How many male and female customers are there? --

SELECT gender, COUNT(*) AS total_customers
FROM customers
GROUP BY gender;

-- Result: Gender-wise customer counts "Female" = 3451 & "Male" = 3592 . --
-- Meaning: Shows how many male and female customers are registered. --


-- Q3. How many customers have churned and how many have stayed? --

SELECT churn, COUNT(*) AS customer_count
FROM churn_labels
GROUP BY churn;

-- Result:  Churned Customer counts for Yes and No ("Yes" = 1834 & "No" = 5209). --
-- Meaning: Shows how many customers left the company and how many stayed. --


-- Q4. What is the average monthly charge? --

SELECT ROUND(AVG(monthly_charges), 2) AS average_monthly_charges
FROM contracts_billing;

-- Result: One average monthly charge value is = 64.13 . --
-- Meaning: Calculates the average amount customers pay per month. --


-- Q5. What contract types are available? --

SELECT DISTINCT contract
FROM contracts_billing;

-- Result: A list of unique contract types :- 1. Month-to-month , 2. One year , 3. Two year. --
-- Meaning: Shows all different contract options available to customers. --



-- Q6. How many customers are in each contract type? --

SELECT contract, COUNT(*) AS total_customers
FROM contracts_billing
GROUP BY contract
ORDER BY total_customers DESC;

-- Result: Customer count for every contract type  1. Month-to-month = 3878, 2. One year = 1465 , 3. Two year = 1700  . --
-- Meaning: Compares the number of customers using each contract. --



-- Q7. Which payment method is used by the most customers? --

SELECT payment_method, COUNT(*) AS total_customers
FROM contracts_billing
GROUP BY payment_method
ORDER BY total_customers DESC
LIMIT 1;

-- Result: The most popular payment method is "Electronic check" and its customer count = 2088 . --
-- Meaning: Identifies the payment method used by the highest number of customers. --



-- Q8. How many customers use each internet service type? --

SELECT internet_service, COUNT(*) AS total_customers
FROM services
GROUP BY internet_service
ORDER BY total_customers DESC;

-- Result: Customer count for each internet service type 1.Fiber optic = 3234 , 2.DSL = 2313 , 3. No = 1496 . --
-- Meaning: Shows which internet service types customers use. --


-- Q9. How many customers have technical support? --


SELECT tech_support, COUNT(*) AS total_customers
FROM services
GROUP BY tech_support;

-- Result: Counts of customers with and without technical support  . --
-- Meaning: Shows how many customers have subscribed to technical support. --


-- Q10. Which customers have monthly charges above 70? --

SELECT customer_id, monthly_charges
FROM contracts_billing
WHERE monthly_charges > 70
ORDER BY monthly_charges DESC;

-- Result: Customer IDs and monthly charges greater than 70. --
-- Meaning: Identifies customers who pay more than 70 per month. --


-- Q11. Which 10 customers have the highest monthly charges. --

SELECT customer_id, monthly_charges
FROM contracts_billing
ORDER BY monthly_charges DESC
LIMIT 10;

-- Result: The 10 customers with the highest monthly charges. --
-- Meaning: Finds the highest-paying customers based on monthly charges. --


-- Q12. What is the average tenure for each contract type? --

SELECT contract,
       ROUND(AVG(tenure_months), 2) AS average_tenure
FROM contracts_billing
GROUP BY contract;

-- Result: Average tenure in months for each contract type 1.Month-to-month = 18.85 , 2.One year = 41.11 , 3.Two year = 55.52 . --
-- Meaning: Compares how long customers stay under different contracts. --


-- Q13. How many customers have churned in each contract type? --

SELECT cb.contract,
       COUNT(*) AS churned_customers
FROM contracts_billing AS cb
INNER JOIN churn_labels AS cl
    ON cb.customer_id = cl.customer_id
WHERE cl.churn = 'Yes'
GROUP BY cb.contract
ORDER BY churned_customers DESC;

-- Result: Churned customer count for each contract type 1. Month-to-month = 1682 , 2. One year = 124 , 3. Two year = 28. --
-- Meaning: Shows which contract types have the most customers leaving. --


-- Q14. Which customers have tenure greater than the average tenure? --

SELECT customer_id, tenure_months
FROM contracts_billing
WHERE tenure_months > (
    SELECT AVG(tenure_months)
    FROM contracts_billing
)
ORDER BY tenure_months DESC;

-- Result: Customers whose tenure is above the overall average. --
-- Meaning: Identifies customers who have stayed longer than average. --


-- Q15. Join customer details with their churn outcome. --

SELECT c.customer_id,
       c.gender,
       c.senior_citizen,
       c.partner,
       c.dependents,
       cl.churn
FROM customers AS c
INNER JOIN churn_labels AS cl
    ON c.customer_id = cl.customer_id
LIMIT 20;

-- Result: Customer details together with their churn status. --
-- Meaning: Combines customer information and churn outcomes using customer_id. --


-- Q16. Join customer, service and billing information for a sample of customers.-- 

SELECT c.customer_id,
       c.gender,
       s.phone_service,
       s.internet_service,
       s.tech_support,
       cb.contract,
       cb.tenure_months,
       cb.monthly_charges
FROM customers AS c
INNER JOIN services AS s
    ON c.customer_id = s.customer_id
INNER JOIN contracts_billing AS cb
    ON c.customer_id = cb.customer_id
LIMIT 20;

-- Result: Combined customer, service and billing details for 20 customers. --
-- Meaning: Connects three tables to get a complete view of selected customers. --


-- Q17. Rank customers by monthly charges using a window function. --

SELECT customer_id,
       monthly_charges,
       RANK() OVER (
           ORDER BY monthly_charges DESC
       ) AS charge_rank
FROM contracts_billing;

-- Result: Each customer gets a rank based on monthly charges. --
-- Meaning: Ranks customers from highest to lowest monthly charges. --
 