SELECT
    id AS card_id,
    client_id AS customer_id,
    card_brand,
    card_type,
    CONCAT('************', RIGHT(card_number, 4)) AS masked_card_number,
    expires,

    CASE
        WHEN UPPER(has_chip) = 'YES' THEN TRUE
        ELSE FALSE
    END AS has_chip,

    num_cards_issued,

    CAST(REPLACE(credit_limit, '$', '') AS DECIMAL(18,2)) AS credit_limit,

    acct_open_date,

    year_pin_last_changed,

    CASE
        WHEN UPPER(card_on_dark_web) = 'YES' THEN TRUE
        ELSE FALSE
    END AS card_on_dark_web

FROM {{ source('raw', 'cards_data') }}