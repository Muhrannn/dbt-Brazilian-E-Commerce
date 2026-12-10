
  
    

  create  table "etl_dbt"."commerce"."dim_sellers__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM "etl_dbt"."commerce"."int_orders_items_sellers"
WHERE seller_id IS NOT NULL
  );
  