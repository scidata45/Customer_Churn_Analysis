-- Churn rate by contract type
SELECT contract, COUNT(*) AS customers,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_percent
FROM customer_features
GROUP BY contract;

-- Churn rate by payment method
SELECT payment_method, COUNT(*) AS customers,
       ROUND(100.0 * SUM(churn) / COUNT(*), 1) AS churn_percent
FROM customer_features
GROUP BY payment_method
ORDER BY churn_percent DESC;
