SELECT  
    TRIM(product_category_name) as product_category_name,
    TRIM(product_category_name_english) as product_category_name_english 
FROM {{ source('staging', 'category_translation') }} 