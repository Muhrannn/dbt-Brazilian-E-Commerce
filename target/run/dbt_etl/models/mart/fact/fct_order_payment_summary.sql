
  
    

  create  table "etl_dbt"."commerce"."fct_order_payment_summary__dbt_tmp"
  
  
    as
  
  (
    SELECT
    ioc.order_id,
    ioc.customer_id,
    ioc.order_status,
    ioc.order_purchase_timestamp,
    ioc.customer_city,
    iop.total_payment
FROM "etl_dbt"."commerce"."int_orders_customers" ioc
LEFT JOIN "etl_dbt"."commerce"."int_orders_payments" iop
    ON ioc.order_id = iop.order_id
WHERE iop.total_payment IS NOT NULL
    AND ioc.order_status = 'Delivered'
  );
  