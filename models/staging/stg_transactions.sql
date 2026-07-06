SELECT
    id AS transaction_id,
    date AS transaction_timestamp,
    client_id AS customer_id,
    card_id,
    CAST(REPLACE(amount, '$', '') AS DECIMAL(18,2)) AS transaction_amount,
    use_chip AS transaction_method,
    merchant_id,
    merchant_city,
    merchant_state,
    CAST(zip AS STRING) AS zip_code,
    mcc AS merchant_category_code,
    NULLIF(errors, '') AS transaction_error
FROM {{ source('raw', 'transactions') }}