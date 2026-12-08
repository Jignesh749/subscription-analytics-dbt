with subs as (
    select customer_id,
           count(*)                                         as subscriptions,
           count(*) filter (where status = 'active')        as active_subscriptions,
           min(start_date)                                  as first_start_date
    from {{ ref('stg_subscriptions') }}
    group by 1
), tickets as (
    select customer_id, count(*) as tickets, avg(hours_to_resolve) as avg_hours_to_resolve
    from {{ ref('stg_support_tickets') }}
    group by 1
)
select
    c.*,
    coalesce(s.subscriptions, 0)        as subscriptions,
    coalesce(s.active_subscriptions, 0) as active_subscriptions,
    s.first_start_date,
    coalesce(t.tickets, 0)              as tickets,
    round(t.avg_hours_to_resolve, 1)    as avg_hours_to_resolve,
    case when coalesce(s.active_subscriptions, 0) > 0 then 'active' else 'churned' end as customer_status
from {{ ref('stg_customers') }} c
left join subs s using (customer_id)
left join tickets t using (customer_id)
