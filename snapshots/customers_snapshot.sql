{% snapshot customers_snapshot %}
{{ config(target_schema='snapshots', unique_key='customer_id', strategy='check',
          check_cols=['region', 'acquisition_channel']) }}
select * from {{ ref('stg_customers') }}
{% endsnapshot %}
