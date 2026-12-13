
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    



select operator_id
from "loom"."main"."dim_operators"
where operator_id is null



  
  
      
    ) dbt_internal_test