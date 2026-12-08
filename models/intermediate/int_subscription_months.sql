-- one row per subscription per active month (spine), used for MRR and churn
with months as (
    select unnest(generate_series(date '2025-01-01', date '2026-11-01', interval 1 month))::date as month_start
)
select
    s.subscription_id,
    s.customer_id,
    s.plan_id,
    p.product_line,
    p.list_price,
    m.month_start
from {{ ref('stg_subscriptions') }} s
join {{ ref('stg_plans') }} p using (plan_id)
join months m
  on m.month_start >= date_trunc('month', s.start_date)
 and (s.end_date is null or m.month_start < date_trunc('month', s.end_date))
