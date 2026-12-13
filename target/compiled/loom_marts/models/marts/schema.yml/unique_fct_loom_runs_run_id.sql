
    
    

select
    run_id as unique_field,
    count(*) as n_records

from "loom"."main"."fct_loom_runs"
where run_id is not null
group by run_id
having count(*) > 1


