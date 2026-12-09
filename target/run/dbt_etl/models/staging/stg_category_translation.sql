
  create view "etl_dbt"."commerce"."stg_category_translation__dbt_tmp"
    
    
  as (
    SELECT  
    TRIM(product_category_name) as product_category_name,
    TRIM(product_category_name_english) as product_category_name_english 
FROM "etl_dbt"."raw"."category_translation"
  );