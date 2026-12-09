
  create view "etl_dbt"."commerce"."stg_products__dbt_tmp"
    
    
  as (
    SELECT 
    TRIM(product_id) AS product_id,
    TRIM(product_category_name) AS product_category_name,
    TRIM(product_name_lenght)::INTEGER AS product_name_length,
    TRIM(product_description_lenght)::INTEGER AS product_description_length,
    TRIM(product_photos_qty)::INTEGER AS product_photos_qty,
    TRIM(product_weight_g)::INTEGER AS product_weight_g,
    TRIM(product_length_cm)::INTEGER AS product_length_cm,
    TRIM(product_height_cm)::INTEGER AS product_height_cm,
    TRIM(product_width_cm)::INTEGER AS product_width_cm

FROM "etl_dbt"."raw"."products"
  );