
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select total_payment
from "etl_dbt"."commerce"."fct_order_payment_summary"
where total_payment is null



  
  
      
    ) dbt_internal_test