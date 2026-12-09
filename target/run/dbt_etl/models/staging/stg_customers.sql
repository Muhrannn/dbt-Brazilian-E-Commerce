
  create view "etl_dbt"."commerce"."stg_customers__dbt_tmp"
    
    
  as (
    SELECT
    TRIM(customer_id) AS customer_id,
    TRIM(customer_unique_id) AS customer_unique_id,
    TRIM(customer_zip_code_prefix) AS customer_zip_code_prefix,
    INITCAP(TRIM(customer_city)) AS customer_city,
    UPPER(TRIM(customer_state)) AS customer_state

FROM "etl_dbt"."raw"."customers"
  );