WITH merchants AS (

    SELECT *
    FROM {{ ref('stg_mcc_codes') }}

)

SELECT

    -- Primary Key
    merchant_category_code,

    -- Merchant Information
    merchant_category_description,

    -- Merchant Group
    CASE
        WHEN LOWER(merchant_category_description) LIKE '%grocery%'
            OR LOWER(merchant_category_description) LIKE '%supermarket%'
            THEN 'Retail'

        WHEN LOWER(merchant_category_description) LIKE '%restaurant%'
            OR LOWER(merchant_category_description) LIKE '%cafe%'
            OR LOWER(merchant_category_description) LIKE '%food%'
            THEN 'Food & Dining'

        WHEN LOWER(merchant_category_description) LIKE '%gas%'
            OR LOWER(merchant_category_description) LIKE '%fuel%'
            OR LOWER(merchant_category_description) LIKE '%service station%'
            THEN 'Transportation'

        WHEN LOWER(merchant_category_description) LIKE '%hotel%'
            OR LOWER(merchant_category_description) LIKE '%motel%'
            OR LOWER(merchant_category_description) LIKE '%resort%'
            THEN 'Travel'

        WHEN LOWER(merchant_category_description) LIKE '%airline%'
            OR LOWER(merchant_category_description) LIKE '%air%'
            THEN 'Travel'

        WHEN LOWER(merchant_category_description) LIKE '%hospital%'
            OR LOWER(merchant_category_description) LIKE '%medical%'
            OR LOWER(merchant_category_description) LIKE '%pharmacy%'
            THEN 'Healthcare'

        WHEN LOWER(merchant_category_description) LIKE '%school%'
            OR LOWER(merchant_category_description) LIKE '%college%'
            OR LOWER(merchant_category_description) LIKE '%education%'
            THEN 'Education'

        ELSE 'Other'

    END AS merchant_group

FROM merchants