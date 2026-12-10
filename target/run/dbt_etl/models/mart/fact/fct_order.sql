
  
    

  create  table "etl_dbt"."commerce"."fct_order__dbt_tmp"
  
  
    as
  
  (
    SELECT
    o.order_id,
    o.customer_id,
    o.order_status,
    o.order_purchase_timestamp,
    o.order_approved_at,
    o.order_delivered_carrier_date,
    o.order_delivered_customer_date,
    o.order_estimated_delivery_date
FROM "etl_dbt"."commerce"."int_orders_customers" o
LEFT JOIN "etl_dbt"."commerce"."dim_customers" dc
    ON o.customer_id = dc.customer_id
  );
  