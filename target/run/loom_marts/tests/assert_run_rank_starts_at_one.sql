
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Fails (returns rows) for any loom whose run_rank has a null or does not start at 1.
select 
    loom_id,
    min(run_rank) as lowest_rank,
    count(*) - count(run_rank) as null_ranks 
from "loom"."main"."fct_loom_runs"
group by loom_id
having min(run_rank) <> 1
    or count(*) - count(run_rank) > 0
  
  
      
    ) dbt_internal_test