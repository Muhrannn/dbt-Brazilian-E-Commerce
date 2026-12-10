
    
    



select geolocation_zip_code_prefix
from "etl_dbt"."commerce"."dim_geolocation"
where geolocation_zip_code_prefix is null


