-- 1. Clean the raw data and create risk brackets
CREATE OR REPLACE VIEW cleaned_credit_data AS
SELECT 
    person_age,
    person_income,
    CASE 
        WHEN person_income < 40000 THEN 'Low Income'
        WHEN person_income BETWEEN 40000 AND 80000 THEN 'Middle Income'
        ELSE 'High Income'
    END AS income_bracket,
    loan_intent,
    loan_amnt,
    loan_int_rate,
    cb_person_default_on_file AS historical_default,
    person_emp_length,
    loan_status AS is_default 
FROM raw_credit_risk_dataset
WHERE person_age < 100 
  AND person_emp_length < 60;

-- 2. Build the main analytical table for the dashboard
CREATE OR REPLACE VIEW dashboard_summary AS
SELECT 
    income_bracket,
    loan_intent,
    historical_default,
    COUNT(*) as total_loans,
    SUM(is_default) as total_defaults,
    ROUND((SUM(is_default) * 100.0 / COUNT(*)), 2) as default_rate_percentage,
    ROUND(AVG(loan_int_rate)::numeric, 2) as avg_interest_rate
FROM cleaned_credit_data
GROUP BY 
    income_bracket,
    loan_intent,
    historical_default;