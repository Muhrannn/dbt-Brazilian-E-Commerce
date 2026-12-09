SELECT  
    TRIM(seller_id) as seller_id,
    TRIM(seller_zip_code_prefix) as seller_zip_code_prefix,
    INITCAP(TRIM(seller_city)) as seller_city,
    UPPER(TRIM(seller_state)) as seller_state
FROM {{ source('staging', 'sellers') }} 