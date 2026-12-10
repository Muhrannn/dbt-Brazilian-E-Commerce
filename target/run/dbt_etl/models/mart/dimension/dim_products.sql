
  
    

  create  table "etl_dbt"."commerce"."dim_products__dbt_tmp"
  
  
    as
  
  (
    SELECT DISTINCT
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
FROM "etl_dbt"."commerce"."int_orders_items_products"
WHERE product_id IS NOT NULL
  );
  