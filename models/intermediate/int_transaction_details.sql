SELECT 
    t.transaction_id,
    t.customer_id
FROM {{ ref('stg_transactions') }} t
LEFT JOIN {{ ref('stg_users_data') }} u
ON t.customer_id = u.customer_id