# Data Dictionary

The data is synthetic. Each customer has one row in each table, linked by customer_id.

## customers
- customer_id: unique ID of the customer
- gender: Male or Female
- senior_citizen: 1 if senior, 0 if not
- partner: Yes or No
- dependents: Yes or No

## services
- phone_service: Yes or No
- multiple_lines: Yes, No, or No phone service
- internet_service: DSL, Fiber optic, or No
- online_security, online_backup, device_protection, tech_support, streaming_tv, streaming_movies: Yes, No, or No internet service

## contracts_billing
- tenure_months: how many months the customer has stayed
- contract: Month-to-month, One year, or Two year
- paperless_billing: Yes or No
- payment_method: Electronic check, Mailed check, Bank transfer (automatic), or Credit card (automatic)
- monthly_charges: amount paid per month
- total_charges: total paid so far (empty for brand-new customers with tenure 0)

## churn_labels
- churn: Yes if the customer left, No if they stayed
