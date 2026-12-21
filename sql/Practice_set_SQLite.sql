-- SELECT, WHERE, DISTINCT, ORDER BY, LIMIT --
-- Q1. display all customer records --
SELECT * from customers;

-- Q2. display only customer_id and gender --
select customer_id , gender from customers;

-- Q3. find all female customers --
select * from customers where gender = 'Female';

-- Q4. find all unique contracts types --
select DISTINCT contract from contracts_billing;

-- Q5. Find the 10 customers with the highest monthly charges --
select customer_id , monthly_charges from contracts_billing
ORDER by monthly_charges DESC
LIMIT 10;

-- Aggregate Functions and GROUP BY --
-- Q6. Count the total number of customers --
SELECT count(*) as total_customers from customers;

-- Q7. Calculate the average monthly charges --
select avg(monthly_charges) as average_charges from contracts_billing;

-- Q8. Find the highest and lowest monthly charges --
SELECT min(monthly_charges) AS MIN_CHARGES, 
		max(monthly_charges) AS MAX_CHAGES 
FROM contracts_billing;

-- Q9. Count customers according to their gender --
SELECT count(customer_id) , gender from customers
GROUP by gender;

-- Q10. Count customers according to their contract type --
SELECT
    contract,
    COUNT(*) AS total_customers
FROM contracts_billing
GROUP BY contract
ORDER BY total_customers DESC;

-- INNER JOIN and LEFT JOIN --
-- Q11. Join customer information with churn information --
select
	c.customer_id,
	c.gender,
	ch.churn
	from customers as c
	INNER join churn_labels as ch
	on c.customer_id = ch.customer_id
	where churn = 'Yes';
	
-- Q12. Display all customers with their churn status using LEFT JOIN
SELECT
	c.customer_id,
	ch.churn
	FROM customers as c
	LEFT JOIN churn_labels as ch 
	on c.customer_id = ch.customer_id;
	
-- Q13. Join customers with their internet services
SELECT
	c.customer_id,
	s.internet_service
	from customers as c
	INNER JOIN services as s 
	on c.customer_id = s.customer_id;
	
-- Q14. Display contract details with customer churn status --
SELECT
    cb.customer_id,
    cb.contract,
    cb.monthly_charges,
    ch.churn
FROM contracts_billing AS cb
INNER JOIN churn_labels AS ch
ON cb.customer_id = ch.customer_id;

-- Q15. Join three tables to display customer details, services and billing information --
SELECT
	c.customer_id,
	c.gender,
	s.internet_service,
	s.phone_service,
	b.monthly_charges,
	b.payment_method
from customers as c
LEFT JOIN services as s
on c.customer_id = s.customer_id
LEFT JOIN contracts_billing as b 
on c.customer_id = b.customer_id;

-- SUBQUERY and CTEs --
-- Q16. Find customers whose monthly charges are above average --
SELECT
	customer_id,
	monthly_charges
	from contracts_billing
	where monthly_charges > (
		SELECT avg(monthly_charges)
			from contracts_billing);
			
--avg monthly charges --
SELECT round(avg(monthly_charges),2)
			from contracts_billing;
			
-- Q17. Find customers whose tenure is above average --
SELECT
	customer_id,
	tenure_months
	from contracts_billing
	where tenure_months > (
		SELECT avg(tenure_months)
			from contracts_billing);
			
-- avg tenure_months --			
SELECT round(avg(tenure_months) ,2)
			from contracts_billing;
			
-- Q18. Find customers who have monthly charges greater than 100 --
SELECT
	count(*)
	customer_id
	from contracts_billing
	where customer_id in (
		select customer_id
			from contracts_billing
			where monthly_charges > 100);
			
-- Q19. Create a CTE to count customers by contract type --
with contract_summary as (
		select 
			contract,
			count(*)
				from contracts_billing
				group by contract
) select * from contract_summary ;

-- Q20. Use a CTE to find customers paying above average --
WITH average_charge AS (
    SELECT AVG(monthly_charges) AS avg_charge
    FROM contracts_billing
)
SELECT
    customer_id,
    monthly_charges
FROM contracts_billing
WHERE monthly_charges > (
    SELECT avg_charge
    FROM average_charge
);

-- Q21. Rank customers according to monthly charges --
SELECT
    customer_id,
    monthly_charges,
    RANK() OVER (
        ORDER BY monthly_charges DESC
    ) AS charge_rank
FROM contracts_billing;

-- Q22. Give every customer a unique row number --
SELECT
    customer_id,
    monthly_charges,
    ROW_NUMBER() OVER (
        ORDER BY monthly_charges DESC
    ) AS row_num
FROM contracts_billing;


-- Q23. Rank customers according to tenure using DENSE_RANK --
SELECT
    customer_id,
    tenure_months,
    DENSE_RANK() OVER (
        ORDER BY tenure_months DESC
    ) AS tenure_rank
FROM contracts_billing;

-- Q24. Display the previous customer's monthly charge using LAG --
SELECT
    customer_id,
    monthly_charges,
    LAG(monthly_charges) OVER (
        ORDER BY tenure_months
    ) AS previous_charge
FROM contracts_billing;

-- Q25. Display the next customer's monthly charge using LEAD --
SELECT
    customer_id,
    monthly_charges,
    LEAD(monthly_charges) OVER (
        ORDER BY tenure_months
    ) AS next_charge
FROM contracts_billing;

