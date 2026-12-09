
  create view "etl_dbt"."commerce"."int_geolocation__dbt_tmp"
    
    
  as (
    SELECT *
FROM "etl_dbt"."commerce"."stg_geolocation"
  );