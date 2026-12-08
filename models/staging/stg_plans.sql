select plan_id, plan_name, product_line, cast(list_price as decimal(10,2)) as list_price
from {{ ref('raw_plans') }}
