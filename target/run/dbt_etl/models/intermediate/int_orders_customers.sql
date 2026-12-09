
  create view "etl_dbt"."commerce"."int_orders_customers__dbt_tmp"
    
    
  as (
    SELECT 
sc.customer_id AS customer_id,
so.order_id AS order_id,
so.order_status AS order_status,
sc.customer_unique_id AS customer_unique_id,
sc.customer_zip_code_prefix AS customer_zip_code_prefix,
sc.customer_city AS customer_city,
sc.customer_state AS customer_state,
so.order_purchase_timestamp AS order_purchase_timestamp,
so.order_approved_at AS order_approved_at,
so.order_delivered_carrier_date AS order_delivered_carrier_date,
so.order_delivered_customer_date AS order_delivered_customer_date,
so.order_estimated_delivery_date AS order_estimated_delivery_date
FROM "etl_dbt"."commerce"."stg_customers" sc 
LEFT JOIN "etl_dbt"."commerce"."stg_orders" so 
    ON sc.customer_id = so.customer_id
  );