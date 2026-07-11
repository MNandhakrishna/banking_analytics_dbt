{{ config(
    materialized='table'
) }}

SELECT

    ---------------------------------------------------------
    -- Customer KPIs
    ---------------------------------------------------------

    (
        SELECT COUNT(*)
        FROM {{ ref('dim_customer') }}
    ) AS total_customers,

    ---------------------------------------------------------
    -- Card KPIs
    ---------------------------------------------------------

    (
        SELECT COUNT(*)
        FROM {{ ref('dim_cards') }}
    ) AS total_cards,

    ---------------------------------------------------------
    -- Merchant KPIs
    ---------------------------------------------------------

    (
        SELECT COUNT(*)
        FROM {{ ref('dim_merchant') }}
    ) AS total_merchant_categories,

    ---------------------------------------------------------
    -- Transaction KPIs
    ---------------------------------------------------------

    (
        SELECT COUNT(*)
        FROM {{ ref('fact_transactions') }}
    ) AS total_transactions,

    (
        SELECT SUM(transaction_amount)
        FROM {{ ref('fact_transactions') }}
    ) AS total_revenue,

    (
        SELECT ROUND(AVG(transaction_amount),2)
        FROM {{ ref('fact_transactions') }}
    ) AS average_transaction,

    (
        SELECT MAX(transaction_amount)
        FROM {{ ref('fact_transactions') }}
    ) AS highest_transaction,

    (
        SELECT MIN(transaction_amount)
        FROM {{ ref('fact_transactions') }}
    ) AS lowest_transaction