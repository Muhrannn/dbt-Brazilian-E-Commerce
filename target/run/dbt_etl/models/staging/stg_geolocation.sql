
  create view "etl_dbt"."commerce"."stg_geolocation__dbt_tmp"
    
    
  as (
    SELECT  
    TRIM(geolocation_zip_code_prefix) AS geolocation_zip_code_prefix,
    TRIM(geolocation_lat)::DOUBLE PRECISION AS geolocation_lat,
    TRIM(geolocation_lng)::DOUBLE PRECISION AS geolocation_lng,
    INITCAP(TRIM(geolocation_city)) AS geolocation_city,
    UPPER(TRIM(geolocation_state)) AS geolocation_state
FROM "etl_dbt"."raw"."geolocation"
  );