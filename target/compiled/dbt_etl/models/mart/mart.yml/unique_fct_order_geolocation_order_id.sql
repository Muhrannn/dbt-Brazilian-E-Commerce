
    
    

select
    order_id as unique_field,
    count(*) as n_records

from "etl_dbt"."commerce"."fct_order_geolocation"
where order_id is not null
group by order_id
having count(*) > 1


