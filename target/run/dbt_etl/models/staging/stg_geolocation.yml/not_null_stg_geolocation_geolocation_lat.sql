
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select geolocation_lat
from "etl_dbt"."commerce"."stg_geolocation"
where geolocation_lat is null



  
  
      
    ) dbt_internal_test