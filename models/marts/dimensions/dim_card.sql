WITH cards AS (

    SELECT *
    FROM {{ ref('stg_cards_data') }}

)

SELECT

    -- Primary Key
    card_id,

    -- Foreign Key
    customer_id,

    -- Card Information
    card_brand,
    card_type,

    has_chip,

    num_cards_issued,

    credit_limit,

    CASE
        WHEN credit_limit < 5000 THEN 'Low'
        WHEN credit_limit BETWEEN 5000 AND 20000 THEN 'Medium'
        WHEN credit_limit BETWEEN 20001 AND 50000 THEN 'High'
        ELSE 'Premium'
    END AS credit_limit_band,

    expires,
    acct_open_date,
    year_pin_last_changed,
    card_on_dark_web

FROM cards