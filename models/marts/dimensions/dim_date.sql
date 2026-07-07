WITH dates AS (

    SELECT DISTINCT
        CAST(transaction_timestamp AS DATE) AS full_date
    FROM {{ ref('stg_transactions') }}

)

SELECT

    -- Primary Key
    CAST(date_format(full_date, 'yyyyMMdd') AS INT) AS date_key,

    -- Date
    full_date,

    -- Year
    YEAR(full_date) AS year,

    -- Quarter
    QUARTER(full_date) AS quarter,

    -- Month
    MONTH(full_date) AS month,

    -- Month Name
    DATE_FORMAT(full_date, 'MMMM') AS month_name,

    -- Week of Year
    WEEKOFYEAR(full_date) AS week_of_year,

    -- Day
    DAY(full_date) AS day_of_month,

    -- Day Name
    DATE_FORMAT(full_date, 'EEEE') AS day_name,

    -- Weekend Flag
    CASE
        WHEN DAYOFWEEK(full_date) IN (1,7) THEN TRUE
        ELSE FALSE
    END AS is_weekend

FROM dates