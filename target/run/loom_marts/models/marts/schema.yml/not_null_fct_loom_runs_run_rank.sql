
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select run_rank
from "loom"."main"."fct_loom_runs"
where run_rank is null



  
  
      
    ) dbt_internal_test