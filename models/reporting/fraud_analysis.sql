{{ config(
    materialized='table'
) }}

WITH failed_transactions AS (

    SELECT

        d.year,
        d.month,
        d.month_name,

        m.merchant_group,

        f.transaction_method,

        f.transaction_amount,

        f.transaction_error

    FROM {{ ref('fact_transactions') }} f

    LEFT JOIN {{ ref('dim_date') }} d
        ON f.date_key = d.date_key

    LEFT JOIN {{ ref('dim_merchant') }} m
        ON f.merchant_category_code = m.merchant_category_code

    WHERE f.transaction_error IS NOT NULL

)

SELECT

    year,

    month,

    month_name,

    merchant_group,

    transaction_method,

    COUNT(*) AS failed_transactions,

    SUM(transaction_amount) AS failed_amount,

    ROUND(AVG(transaction_amount),2) AS average_failed_amount

FROM failed_transactions

GROUP BY

    year,
    month,
    month_name,
    merchant_group,
    transaction_method

ORDER BY

    year,
    month,
    failed_transactions DESC