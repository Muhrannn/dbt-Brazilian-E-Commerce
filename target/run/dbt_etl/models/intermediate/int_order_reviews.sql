
  create view "etl_dbt"."commerce"."int_order_reviews__dbt_tmp"
    
    
  as (
    SELECT
    *
FROM "etl_dbt"."commerce"."stg_order_reviews"
  );