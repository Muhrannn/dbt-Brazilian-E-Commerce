
    
    

with all_values as (

    select
        order_status as value_field,
        count(*) as n_records

    from "etl_dbt"."commerce"."fct_order"
    group by order_status

)

select *
from all_values
where value_field not in (
    'created','approved','invoiced','processing','shipped','delivered','unavailable','canceled'
)


