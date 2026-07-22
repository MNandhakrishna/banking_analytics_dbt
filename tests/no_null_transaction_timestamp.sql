select *
from {{ ref('fact_transactions') }}
where transaction_timestamp is null