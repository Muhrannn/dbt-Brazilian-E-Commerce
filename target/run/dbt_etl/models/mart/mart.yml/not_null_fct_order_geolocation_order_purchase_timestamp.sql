
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select order_purchase_timestamp
from "etl_dbt"."commerce"."fct_order_geolocation"
where order_purchase_timestamp is null



  
  
      
    ) dbt_internal_test