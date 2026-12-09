
  create view "etl_dbt"."commerce"."stg_order_payments__dbt_tmp"
    
    
  as (
    SELECT  
    TRIM(order_id) AS order_id,
    TRIM(payment_sequential)::INTEGER AS payment_sequential,
    TRIM(payment_type) AS payment_type,
    TRIM(payment_installments):: INTEGER AS payment_installments,
    TRIM(payment_value)::NUMERIC(10,2) AS payment_value
FROM "etl_dbt"."raw"."order_payments"
  );