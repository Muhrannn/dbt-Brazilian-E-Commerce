
    
    

select
    order_id as unique_field,
    count(*) as n_records

from "etl_dbt"."commerce"."fct_order_payment_summary"
where order_id is not null
group by order_id
having count(*) > 1


