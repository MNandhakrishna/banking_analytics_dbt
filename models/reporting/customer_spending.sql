{{ config(
    materialized='table'
) }}

WITH customer_transactions AS (

    SELECT

        f.customer_id,

        c.age_group,
        c.income_band,
        c.credit_rating,

        f.transaction_id,
        f.transaction_amount

    FROM {{ ref('fact_transactions') }} f

    LEFT JOIN {{ ref('dim_customer') }} c
        ON f.customer_id = c.customer_id

)

SELECT

    customer_id,

    age_group,

    income_band,

    credit_rating,

    COUNT(transaction_id) AS total_transactions,

    SUM(transaction_amount) AS total_spending,

    ROUND(AVG(transaction_amount),2) AS average_transaction_amount,

    MAX(transaction_amount) AS highest_transaction,

    MIN(transaction_amount) AS lowest_transaction,

    DENSE_RANK() OVER(

        ORDER BY SUM(transaction_amount) DESC

    ) AS customer_spending_rank

FROM customer_transactions

GROUP BY

    customer_id,
    age_group,
    income_band,
    credit_rating