
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  
    
    

select
    operator_id as unique_field,
    count(*) as n_records

from "loom"."main"."dim_operators"
where operator_id is not null
group by operator_id
having count(*) > 1



  
  
      
    ) dbt_internal_test