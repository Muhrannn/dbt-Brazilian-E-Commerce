
  create view "etl_dbt"."commerce"."int_orders_payments__dbt_tmp"
    
    
  as (
    SELECT
    order_id,
    SUM(payment_value) AS total_payment,
    COUNT(*) AS total_payment_records,
    AVG(payment_value) AS avg_payment,
    MAX(payment_value) AS max_payment,
    MIN(payment_value) AS min_payment,
    MAX(payment_installments) AS max_payment_installments
FROM "etl_dbt"."commerce"."stg_order_payments"
GROUP BY order_id
  );