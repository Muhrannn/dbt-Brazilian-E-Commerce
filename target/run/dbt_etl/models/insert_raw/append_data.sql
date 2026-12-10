
  create view "etl_dbt"."commerce"."append_data__dbt_tmp"
    
    
  as (
    COPY raw.customers
FROM '/data/olist_customers_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.geolocation
FROM '/data/olist_geolocation_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.order_items
FROM '/data/olist_order_items_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.order_payments
FROM '/data/olist_order_payments_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.order_reviews
FROM '/data/olist_order_reviews_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.orders
FROM '/data/olist_orders_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.products
FROM '/data/olist_products_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.sellers
FROM '/data/olist_sellers_dataset.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');

COPY raw.category_translation
FROM '/data/product_category_name_translation.csv'
WITH (FORMAT CSV, HEADER TRUE, DELIMITER ',');
  );