
  
    

  create  table "etl_dbt"."commerce"."dim_date__dbt_tmp"
  
  
    as
  
  (
    WITH date_range AS (
    SELECT
        MIN(order_purchase_timestamp::DATE) AS min_date,
        MAX(order_purchase_timestamp::DATE) AS max_date
    FROM "etl_dbt"."commerce"."int_orders_customers"
),

date_series AS (
    SELECT
        GENERATE_SERIES(
            min_date,
            max_date,
            INTERVAL '1 day'
        )::DATE AS full_date
    FROM date_range
)

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::INT AS date_key,
    full_date,
    EXTRACT(DAY FROM full_date)::INT AS day,
    EXTRACT(MONTH FROM full_date)::INT AS month,
    EXTRACT(YEAR FROM full_date)::INT AS year
FROM date_series
  );
  