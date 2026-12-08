-- monthly recurring revenue movements by product line: new, retained, churned
with m as (select * from {{ ref('int_subscription_months') }}),
flags as (
    select *,
        lag(month_start) over (partition by subscription_id order by month_start) as prev_month,
        lead(month_start) over (partition by subscription_id order by month_start) as next_month
    from m
)
select
    month_start,
    product_line,
    count(*)                                                        as active_subscriptions,
    sum(list_price)                                                 as mrr,
    sum(case when prev_month is null then list_price else 0 end)    as new_mrr,
    count(*) filter (where next_month is null
                     and month_start < date '2026-11-01')           as churning_subscriptions,
    sum(case when next_month is null and month_start < date '2026-11-01'
             then list_price else 0 end)                            as churned_mrr
from flags
group by 1, 2
order by 1, 2
