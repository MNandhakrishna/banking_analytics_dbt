{{ config(
    materialized='table'
) }}

WITH merchant_transactions AS (

    SELECT

        f.merchant_category_code,

        m.merchant_category_description,
        m.merchant_group,

        f.transaction_id,
        f.transaction_amount

    FROM {{ ref('fact_transactions') }} f

    LEFT JOIN {{ ref('dim_merchant') }} m
        ON f.merchant_category_code = m.merchant_category_code

)

SELECT

    merchant_category_code,

    merchant_category_description,

    merchant_group,

    COUNT(transaction_id) AS total_transactions,

    SUM(transaction_amount) AS total_revenue,

    ROUND(AVG(transaction_amount),2) AS average_transaction,

    MAX(transaction_amount) AS highest_transaction,

    MIN(transaction_amount) AS lowest_transaction,

    DENSE_RANK() OVER(
        ORDER BY SUM(transaction_amount) DESC
    ) AS merchant_rank

FROM merchant_transactions

GROUP BY

    merchant_category_code,
    merchant_category_description,
    merchant_group