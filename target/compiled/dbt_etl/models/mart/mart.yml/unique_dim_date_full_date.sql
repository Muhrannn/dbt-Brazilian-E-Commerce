
    
    

select
    full_date as unique_field,
    count(*) as n_records

from "etl_dbt"."commerce"."dim_date"
where full_date is not null
group by full_date
having count(*) > 1


