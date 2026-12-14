
  
    

  create  table "etl_dbt"."commerce"."fct_order_geolocation__dbt_tmp"
  
  
    as
  
  (
    SELECT
    ioc.order_id,
    ioc.customer_id,
    ioc.order_status,
    ioc.order_purchase_timestamp,
    ioc.customer_city,
    ioc.customer_state,
    ioc.customer_zip_code_prefix,
    dg.geolocation_lat,
    dg.geolocation_lng
FROM "etl_dbt"."commerce"."int_orders_customers" ioc
LEFT JOIN "etl_dbt"."commerce"."dim_geolocation" dg
    ON ioc.customer_zip_code_prefix = dg.geolocation_zip_code_prefix
  );
  