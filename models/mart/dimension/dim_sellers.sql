SELECT DISTINCT
    seller_id,
    seller_zip_code_prefix,
    seller_city,
    seller_state
FROM {{ ref('int_orders_items_sellers') }}
WHERE seller_id IS NOT NULL