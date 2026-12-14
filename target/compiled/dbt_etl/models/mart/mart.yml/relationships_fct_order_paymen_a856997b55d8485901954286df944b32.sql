
    
    

with child as (
    select customer_id as from_field
    from "etl_dbt"."commerce"."fct_order_payment_summary"
    where customer_id is not null
),

parent as (
    select customer_id as to_field
    from "etl_dbt"."commerce"."dim_customers"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


