
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select active_flag
from "loom"."main"."dim_operators"
where active_flag is null



  
  
      
    ) dbt_internal_test