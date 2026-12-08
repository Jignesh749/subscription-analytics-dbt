select * from {{ ref('stg_invoices') }} where net_amount > gross_amount
