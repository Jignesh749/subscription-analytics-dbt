select ticket_id, customer_id, cast(opened_date as date) as opened_date, category, hours_to_resolve
from {{ ref('raw_support_tickets') }}
