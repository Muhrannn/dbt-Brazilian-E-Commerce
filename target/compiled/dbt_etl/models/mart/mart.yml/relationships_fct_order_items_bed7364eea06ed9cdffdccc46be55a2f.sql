
    
    

with child as (
    select order_id as from_field
    from "etl_dbt"."commerce"."fct_order_items"
    where order_id is not null
),

parent as (
    select order_id as to_field
    from "etl_dbt"."commerce"."fct_order"
)

select
    from_field

from child
left join parent
    on child.from_field = parent.to_field

where parent.to_field is null


