
  create view "etl_dbt"."commerce"."int_orders_items_sellers__dbt_tmp"
    
    
  as (
    SELECT
    soi.order_id AS order_id,
    soi.order_item_id AS order_item_id,
    soi.product_id AS product_id,
    soi.seller_id AS seller_id,
    soi.shipping_limit_date AS shipping_limit_date,
    soi.price AS price,
    soi.freight_value AS freight_value,
    ss.seller_zip_code_prefix AS seller_zip_code_prefix,
    ss.seller_city AS seller_city,
    ss.seller_state AS seller_state

FROM "etl_dbt"."commerce"."stg_order_items" soi
LEFT JOIN "etl_dbt"."commerce"."stg_sellers" ss
    ON soi.seller_id = ss.seller_id
  );