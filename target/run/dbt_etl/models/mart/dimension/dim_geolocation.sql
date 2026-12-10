
  
    

  create  table "etl_dbt"."commerce"."dim_geolocation__dbt_tmp"
  
  
    as
  
  (
    SELECT
    geolocation_zip_code_prefix,
    AVG(geolocation_lat) AS geolocation_lat,
    AVG(geolocation_lng) AS geolocation_lng,
    MAX(geolocation_city) AS geolocation_city,
    MAX(geolocation_state) AS geolocation_state
FROM "etl_dbt"."commerce"."int_geolocation"
WHERE geolocation_zip_code_prefix IS NOT NULL
GROUP BY
    geolocation_zip_code_prefix
  );
  