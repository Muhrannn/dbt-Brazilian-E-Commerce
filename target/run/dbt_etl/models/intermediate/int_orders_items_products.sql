
  create view "etl_dbt"."commerce"."int_orders_items_products__dbt_tmp"
    
    
  as (
    SELECT  
    soi.order_id AS order_id,
    soi.product_id AS product_id,
    sp.product_category_name AS product_category_name, 
    so.product_category_name_english AS product_category_name_english,
    soi.order_item_id AS order_item_id,
    soi.seller_id AS seller_id,
    soi.price AS price,
    soi.freight_value AS freight_value,
    sp.product_name_length AS product_name_length,
    sp.product_description_length AS product_description_length,
    sp.product_photos_qty AS product_photos_qty,
    sp.product_weight_g AS product_weight_g,
    sp.product_length_cm AS product_length_cm,
    sp.product_height_cm AS product_height_cm,
    sp.product_width_cm AS product_width_cm,
    soi.shipping_limit_date AS shipping_limit_date
FROM "etl_dbt"."commerce"."stg_order_items" soi 
LEFT JOIN "etl_dbt"."commerce"."stg_products" sp 
    ON soi.product_id = sp.product_id  
LEFT JOIN "etl_dbt"."commerce"."stg_category_translation" so 
    ON sp.product_category_name = so.product_category_name
  );