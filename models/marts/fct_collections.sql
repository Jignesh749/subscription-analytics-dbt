select
    invoice_month,
    count(*)                                                    as invoices,
    sum(net_amount)                                             as billed,
    sum(net_amount) filter (where payment_status = 'paid')      as collected,
    round(100.0 * count(*) filter (where payment_status = 'failed') / count(*), 2) as failed_payment_pct
from {{ ref('stg_invoices') }}
group by 1
order by 1
