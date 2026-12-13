
    
    

select
    operator_id as unique_field,
    count(*) as n_records

from "loom"."main"."dim_operators"
where operator_id is not null
group by operator_id
having count(*) > 1


