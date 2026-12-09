
  create view "etl_dbt"."commerce"."stg_order_items__dbt_tmp"
    
    
  as (
    SELECT  
    TRIM(order_id) AS order_id,
    TRIM(order_item_id)::INT AS order_item_id,
    TRIM(product_id) AS product_id,
    TRIM(seller_id) AS seller_id,
    NULLIF(TRIM(shipping_limit_date), '')::TIMESTAMP AS shipping_limit_date,
    NULLIF(TRIM(price), '')::NUMERIC(10,2) AS price,
    NULLIF(TRIM(freight_value), '')::NUMERIC(10,2) AS freight_value
FROM "etl_dbt"."raw"."order_items"
  );