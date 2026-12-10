
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  SELECT *
FROM "etl_dbt"."commerce"."fct_order_items"
WHERE price < 0
  
  
      
    ) dbt_internal_test