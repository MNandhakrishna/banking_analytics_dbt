{{ config(

    materialized='incremental',

    incremental_strategy='merge',

    unique_key='transaction_id',

    partition_by=['transaction_year','transaction_month'],

    post_hook=[
        "OPTIMIZE {{ this }} ZORDER BY (customer_id, transaction_timestamp)",
        "ANALYZE TABLE {{ this }} COMPUTE STATISTICS"
    ]

) }}

WITH transactions AS (

    SELECT *
    FROM {{ ref('stg_transactions') }}

)

SELECT

    ---------------------------------------------------------
    -- Primary Key
    ---------------------------------------------------------

    transaction_id,

    ---------------------------------------------------------
    -- Date Dimension Key
    ---------------------------------------------------------

    CAST(date_format(transaction_timestamp,'yyyyMMdd') AS INT) AS date_key,

    ---------------------------------------------------------
    -- Partition Columns
    ---------------------------------------------------------

    YEAR(transaction_timestamp)  AS transaction_year,

    MONTH(transaction_timestamp) AS transaction_month,

    ---------------------------------------------------------
    -- Foreign Keys
    ---------------------------------------------------------

    customer_id,

    card_id,

    merchant_category_code,

    ---------------------------------------------------------
    -- Business Keys
    ---------------------------------------------------------

    merchant_id,

    ---------------------------------------------------------
    -- Measures
    ---------------------------------------------------------

    transaction_amount,

    ---------------------------------------------------------
    -- Transaction Attributes
    ---------------------------------------------------------

    transaction_timestamp,

    transaction_method,

    transaction_error

FROM transactions

{% if is_incremental() %}

WHERE transaction_timestamp >= (

    SELECT
        date_sub(
            MAX(transaction_timestamp),
            {{ var('incremental_buffer_days', 7) }}
        )
    FROM {{ this }}

)

{% endif %}