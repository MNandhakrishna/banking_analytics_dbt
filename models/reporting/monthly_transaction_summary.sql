{{ config(
    materialized='table'
) }}

WITH monthly_transactions AS (

    SELECT

        d.year,
        d.month,
        d.month_name,

        f.transaction_id,
        f.transaction_amount

    FROM {{ ref('fact_transactions') }} f

    LEFT JOIN {{ ref('dim_date') }} d
        ON f.date_key = d.date_key

)

SELECT

    year,

    month,

    month_name,

    COUNT(transaction_id) AS total_transactions,

    SUM(transaction_amount) AS total_revenue,

    ROUND(AVG(transaction_amount),2) AS average_transaction,

    MAX(transaction_amount) AS highest_transaction,

    MIN(transaction_amount) AS lowest_transaction

FROM monthly_transactions

GROUP BY

    year,
    month,
    month_name

ORDER BY

    year,
    month