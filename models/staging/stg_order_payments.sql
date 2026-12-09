SELECT  
    TRIM(order_id) AS order_id,
    TRIM(payment_sequential)::INTEGER AS payment_sequential,
    TRIM(payment_type) AS payment_type,
    TRIM(payment_installments):: INTEGER AS payment_installments,
    TRIM(payment_value)::NUMERIC(10,2) AS payment_value
FROM {{ source('staging', 'order_payments') }}