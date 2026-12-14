
    
    



select order_purchase_timestamp
from "etl_dbt"."commerce"."fct_order_geolocation"
where order_purchase_timestamp is null


