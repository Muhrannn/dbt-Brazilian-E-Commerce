
  create view "etl_dbt"."commerce"."stg_order_reviews__dbt_tmp"
    
    
  as (
    SELECT  
    TRIM(review_id) AS review_id,
    TRIM(order_id) AS order_id,
    TRIM(review_score):: INTEGER AS review_score,
    TRIM(review_comment_title) AS review_comment_title,
    TRIM(review_comment_message) AS review_comment_message,
    NULLIF(TRIM(review_creation_date), ''):: TIMESTAMP AS review_creation_date,
    NULLIF(TRIM(review_answer_timestamp), ''):: TIMESTAMP AS review_answer_timestamp
FROM "etl_dbt"."raw"."order_reviews"
  );