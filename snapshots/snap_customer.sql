{% snapshot customer_snapshot %}

{{
    config(
        target_schema='snapshots',
        unique_key='customer_id',
        strategy='check',
        check_cols=[
            'per_capita_income',
            'yearly_income',
            'credit_score',
            'total_debt'
        ]
    )
}}

SELECT

    customer_id,
    current_age,
    retirement_age,
    birth_year,
    birth_month,
    gender,
    address,
    latitude,
    longitude,
    per_capita_income,
    yearly_income,
    total_debt,
    credit_score,
    num_credit_cards

FROM {{ ref('stg_users_data') }}

{% endsnapshot %}