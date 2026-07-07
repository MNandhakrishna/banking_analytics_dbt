WITH customers AS (

    SELECT *
    FROM {{ ref('stg_users_data') }}

)

SELECT

    -- Primary Key
    customer_id,

    -- Customer Information
    current_age,

    CASE
        WHEN current_age < 18 THEN 'Under 18'
        WHEN current_age BETWEEN 18 AND 24 THEN 'Young Adult'
        WHEN current_age BETWEEN 25 AND 39 THEN 'Adult'
        WHEN current_age BETWEEN 40 AND 59 THEN 'Middle Age'
        ELSE 'Senior'
    END AS age_group,

    retirement_age,
    gender,

    -- Financial Information
    per_capita_income,
    yearly_income,

    CASE
        WHEN yearly_income < 30000 THEN 'Low Income'
        WHEN yearly_income < 75000 THEN 'Middle Income'
        WHEN yearly_income < 150000 THEN 'High Income'
        ELSE 'Very High Income'
    END AS income_band,

    total_debt,

    CASE
        WHEN yearly_income > 0
        THEN ROUND(total_debt / yearly_income, 2)
        ELSE NULL
    END AS debt_to_income_ratio,

    -- Credit Information
    credit_score,

    CASE
        WHEN credit_score >= 800 THEN 'Exceptional'
        WHEN credit_score >= 740 THEN 'Very Good'
        WHEN credit_score >= 670 THEN 'Good'
        WHEN credit_score >= 580 THEN 'Fair'
        ELSE 'Poor'
    END AS credit_rating,

    num_credit_cards

FROM customers