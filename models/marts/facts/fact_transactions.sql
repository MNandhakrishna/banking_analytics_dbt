{{ config(
    materialized='incremental',
    unique_key='transaction_id',
    incremental_strategy='merge'
) }}

WITH transactions AS (

    SELECT *
    FROM {{ ref('stg_transactions') }}

)

SELECT

    -- Primary Key
    transaction_id,

    -- Date Dimension Key
    CAST(date_format(transaction_timestamp, 'yyyyMMdd') AS INT) AS date_key,

    -- Foreign Keys
    customer_id,
    card_id,
    merchant_category_code,

    -- Business Key
    merchant_id,

    -- Transaction Details
    transaction_timestamp,
    transaction_method,
    transaction_error,

    -- Measure
    transaction_amount

FROM transactions

{% if is_incremental() %}

WHERE transaction_timestamp >= (

    SELECT
        date_sub(MAX(transaction_timestamp), 7)
    FROM {{ this }}

)

{% endif %}