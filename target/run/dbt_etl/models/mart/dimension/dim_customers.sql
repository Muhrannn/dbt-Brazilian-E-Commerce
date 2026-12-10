
  
    

  create  table "etl_dbt"."commerce"."dim_customers__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
FROM "etl_dbt"."commerce"."int_orders_customers"
  );
  