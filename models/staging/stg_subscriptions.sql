select
    subscription_id,
    customer_id,
    plan_id,
    cast(start_date as date)                          as start_date,
    cast(nullif(end_date, '') as date)                as end_date,
    status
from {{ ref('raw_subscriptions') }}
