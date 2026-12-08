select
    customer_id,
    lower(trim(email))            as email,
    region,
    cast(signup_date as date)     as signup_date,
    acquisition_channel
from {{ ref('raw_customers') }}
