
  
    

  create  table "etl_dbt"."commerce"."fct_order_items__dbt_tmp"
  
  
    as
  
  (
    SELECT
    oi.order_id,
    oi.order_item_id,
    dp.product_id,
    ds.seller_id,
    oi.price,
    oi.freight_value,
    oi.shipping_limit_date
FROM "etl_dbt"."commerce"."int_orders_items_products" oi
LEFT JOIN "etl_dbt"."commerce"."dim_products" dp
    ON oi.product_id = dp.product_id
LEFT JOIN "etl_dbt"."commerce"."dim_sellers" ds
    ON oi.seller_id = ds.seller_id
  );
  