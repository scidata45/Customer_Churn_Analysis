-- ===== Week 3: Intermediate SQL (24 to 30 December) ===== --

-- === DAY 1 (24 Dec) === --
-- Q1. share of churn customers by contract --
-- Meaning :- which contracts do most leavers comes from --

SELECT contract, COUNT(*) AS churned,
       ROUND(100.0*COUNT(*)/(SELECT SUM(churn) FROM customer_features),1) AS share_of_churn
FROM customer_features
WHERE churn=1
GROUP BY contract;

-- Result: Month-to-month 91.7%, one year 6.8%, two year 1.5%
-- Insight: Retention work should start with month-to-month.


-- Q2. churn by contract and senior status -- 
-- Meaning :- do seniors leave more on same contract ?

SELECT contract , senior_citizen , COUNT(*) as customers  , 
      ROUND(100.0*AVG(churn),1) AS churn_rate 
FROM customer_features
GROUP by contract , senior_citizen ;
-- Result: Month-to-month: senior 50.8%, non-senior 41.9% --
-- Insight: Seniors churn more in every contract type. --


-- Q3. Average charge by contract and churn --
-- Meaning :- did leavers pay more --

SELECT contract , churn , ROUND(AVG(monthly_charges),2) AS avg_charge
FROM customer_features
ORDER by contract , churn ; 

-- Result: Month-to-month: churned 76.48, stayed 54.84 --
-- Insight: Churned customers paid more in every contract. --

  -- ===== Day 2 (25 Dec): Contract and tenure =====
  
-- Q4. Revenue lost by contract --
-- Meaning: How much monthly money left? --

SELECT contract , ROUND(SUM(monthly_charges),2) as revenue_lost
FROM customer_features 
WHERE churn = 1
GROUP by contract
ORDER by revenue_lost DESC;

-- Result: Month-to-month 128641.30, one year 9776.77, two year 2388.50 --
-- Insight: Most lost revenue is month-to-month. --

 
-- Q5. Average tenure by churn --
-- Meaning: How long did leavers stay? --

SELECT churn , ROUND(AVG(tenure_months),1) as avg_tenure
FROM customer_features
GROUP by churn ;

-- Result: Churned 15.4 months, stayed 38.3 months --
-- Insight: Leavers tend to be newer customers. --


-- Q6. Churn by tenure group --
-- Meaning: When is the risk highest? --

SELECT CASE WHEN tenure_months<=12 THEN '0-12'
            WHEN tenure_months<=24 THEN '13-24'
            WHEN tenure_months<=48 THEN '25-48'
            ELSE '49+' END AS tenure_group,
       COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY tenure_group;


-- Result: 0-12: 52.3%, 13-24: 36.5%, 25-48: 16.5%, 49+: 4.4% --
-- Insight: The first year is the riskiest. --


-- ===== Day 3 (26 Dec): Tenure and payment =====

-- Q7. Large tenure groups (HAVING) --
-- Meaning: Which groups have over 1500 customers? --

SELECT CASE WHEN tenure_months<=12 THEN '0-12'
            WHEN tenure_months<=24 THEN '13-24'
            WHEN tenure_months<=48 THEN '25-48'
            ELSE '49+' END AS tenure_group,
       COUNT(*) AS customers
FROM customer_features
GROUP BY tenure_group
HAVING COUNT(*)>1500;

-- Result: 0-12: 1964, 25-48: 1888, 49+: 2085 --
-- Insight: The high-risk first year is also a large group. --


-- Q8. Top contract and tenure combinations --
-- Meaning: Which mix is riskiest? --

SELECT contract, CASE WHEN tenure_months<=12 THEN '0-12'
            WHEN tenure_months<=24 THEN '13-24'
            WHEN tenure_months<=48 THEN '25-48'
            ELSE '49+' END AS tenure_group,
       COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY contract, tenure_group
ORDER BY churn_rate DESC
LIMIT 3;

-- Result: Month-to-month: 0-12 53.7%, 13-24 41.1%, 25-48 32.5% --
-- Insight: Target new month-to-month customers. --


-- Q9. Automatic and other payments --
-- Meaning: Is automatic payment linked to staying? --

SELECT CASE WHEN payment_method LIKE '%(automatic)' THEN 'Automatic'
            ELSE 'Not automatic' END AS payment_type,
       COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY payment_type;

-- Result: Automatic 18.0%, not automatic 36.0% --
-- Insight: Consider encouraging automatic payment. --


-- ===== Day 4 (27 Dec): Payment =====

-- Q10. Payment methods above 20% churn --
-- Meaning: Which methods are risky? --

SELECT payment_method, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY payment_method
HAVING AVG(churn)>0.20;

-- Result: Electronic check 42.3%, mailed check 23.5% --
-- Insight: Electronic check needs attention. --

-- Q11. Revenue lost by payment method --
-- Meaning: Which method loses most money? --

SELECT payment_method, ROUND(SUM(monthly_charges),2) AS revenue_lost
FROM customer_features
WHERE churn=1
GROUP BY payment_method
ORDER BY revenue_lost DESC;

-- Result: Electronic check 67501.04, credit card 27491.76, bank transfer 26752.80, mailed check 19060.97 --
-- Insight: Electronic check is the biggest loss. --


-- Q12. Churn by paperless billing --
-- Meaning: Does billing type matter? --

SELECT paperless_billing, COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY paperless_billing;

-- Result: Paperless 26.9%, not paperless 24.8% --
-- Insight: The difference is small. --


-- ===== Day 5 (28 Dec): Services =====

-- Q13. Churn by internet service (JOIN) --
-- Meaning: Do services differ? --

SELECT s.internet_service, COUNT(*) AS customers,
       ROUND(100.0*SUM(CASE WHEN l.churn='Yes' THEN 1 ELSE 0 END)/COUNT(*),1) AS churn_rate
FROM services s
JOIN churn_labels l ON s.customer_id=l.customer_id
GROUP BY s.internet_service
ORDER by churn_rate DESC ;

-- Result: Fiber 38.1%, DSL 22.1%, none 5.9% --
-- Insight: Investigate price or quality for fiber. --


-- Q14. Churn by tech support --
-- Meaning: Do customers without support leave more? --

SELECT tech_support, COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY tech_support;

-- Result: No 33.6%, yes 26.1%, no internet 5.9% --
-- Insight: Support is linked to lower churn. --
 
 
-- Q15. Churn by online security --
-- Meaning: Do customers without security leave more? --

SELECT online_security, COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY online_security; 

-- Result: No 32.2%, yes 29.7%, no internet 5.9% --
-- Insight: The difference is small. --


-- ===== Day 6 (29 Dec): Segments and summary =====

-- Q16. High-risk segments (HAVING) --
-- Meaning: Which large group exceeds 40% churn? --

SELECT contract, internet_service, COUNT(*) AS customers, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY contract, internet_service
HAVING COUNT(*)>100 AND AVG(churn)>0.40;

-- Result: Month-to-month fiber: 1785 customers, 62.5% --
-- Insight: This is the main segment to act on. --


-- Q17. Overall churn --
-- Meaning: What is the baseline? --

SELECT COUNT(*) AS customers, SUM(churn) AS churned, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features;

-- Result: 7043 customers, 1834 churned, 26.0% --
-- Insight: Compare every segment with 26%.--


-- Q18. Five biggest losses --
-- Meaning: Which segments cost most? --

SELECT contract, internet_service, payment_method,
       ROUND(SUM(monthly_charges),2) AS revenue_lost
FROM customer_features
WHERE churn=1
GROUP BY contract, internet_service, payment_method
ORDER BY revenue_lost DESC
LIMIT 5;

-- Result: Top: month-to-month, fiber, electronic check, 49242.14 --
-- Insight: Contact this group first. --

-- ============= CONSTRAINT & SUBQUERY ================ -- 

-- Q19. Primary keys (Constraints) --
-- Meaning: Which column identifies each row? --

SELECT m.name AS table_name , p.name AS column_name
from sqlite_master m , pragma_table_info(m.name) p
WHERE m.type = 'table' AND p.pk = 1 ; 

-- Result: customer_id in all 4 tables --
-- Insight: No customer can repeat within a table. --


-- Q20. NOT NULL and CHECK rules (Constraints) --
-- Meaning: Which values are required or restricted? --

select name , sql from sqlite_master
WHERE type = 'table';

-- Result: The table definitions show the rules --
-- Insight: Invalid data is blocked when it is entered. --


-- Q21. Foreign keys (Constraints) --
-- Meaning: Which columns link the tables? --

SELECT m.name AS table_name, f."from" AS column_name, f."table" AS refers_to
FROM sqlite_master m, pragma_foreign_key_list(m.name) f
WHERE m.type='table';

-- Result: services, contracts_billing and churn_labels link to customers --
-- Insight: Every record belongs to a customer. --


-- Q22. UNIQUE and DEFAULT (Constraints) --
-- Meaning: Can emails repeat, and what is filled in automatically? --

CREATE TABLE test_contacts (
    id INTEGER PRIMARY KEY,
    email TEXT UNIQUE,
    status TEXT DEFAULT 'New'
);
INSERT INTO test_contacts (email) VALUES ('a@test.com');
SELECT * FROM test_contacts;
INSERT INTO test_contacts (email) VALUES ('a@test.com');

-- Result: Status becomes New, and the repeated email gives an error --
-- Insight: These rules keep data clean. --


-- Q23. Above average charge (Subquery) --
-- Meaning: Who pays more than the typical customer? --

SELECT count(customer_id) , monthly_charges
FROM contracts_billing
WHERE monthly_charges > (SELECT AVG(monthly_charges) FROM contracts_billing) ;

-- Result: 3679 customers --
-- Insight: These are the higher-paying customers. --


-- Q24. Above contract average (Subquery) --
-- Meaning: Who pays more than others on the same contract? --

SELECT b.customer_id, b.contract, b.monthly_charges
FROM contracts_billing b
WHERE b.monthly_charges > (SELECT AVG(x.monthly_charges)
                           FROM contracts_billing x
                           WHERE x.contract=b.contract);

-- Result: 3681 customers --
-- Insight: This compares similar customers fairly. --


-- Q25.  Risky payment methods (Subquery) --
-- Meaning: Which methods churn more than average? --

SELECT payment_method, ROUND(100.0*AVG(churn),1) AS churn_rate
FROM customer_features
GROUP BY payment_method
HAVING AVG(churn) > (SELECT AVG(churn) FROM customer_features);

-- Result: Electronic check 42.3% --
-- Insight: It is the only method above the overall 26.0%. --




