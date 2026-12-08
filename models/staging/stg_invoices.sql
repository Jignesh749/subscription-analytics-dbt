select
    invoice_id,
    subscription_id,
    cast(invoice_date as date)                         as invoice_date,
    date_trunc('month', cast(invoice_date as date))    as invoice_month,
    cast(amount as decimal(10,2))                      as gross_amount,
    cast(discount as decimal(10,2))                    as discount,
    cast(amount - discount as decimal(10,2))           as net_amount,
    payment_status
from {{ ref('raw_invoices') }}
