select * from {{ ref('fct_mrr') }} where mrr < 0 or new_mrr < 0 or churned_mrr < 0
