-- dbt model: customer totals, duplicates removed
with deduped as (
  select *, row_number() over (partition by order_id order by order_date) as rn
  from {{ ref('stg_orders') }}
)
select customer_id, sum(amount) as total_spent, count(*) as orders
from deduped where rn = 1
group by customer_id
