
    

    create  table
      "loom"."main"."dim_operators__dbt_tmp"
  
    
    as (
      with operators as (

    select
        operator_id,
        full_name,
        shift,
        last_active_date,
        datediff('day', last_active_date, date '2024-06-30') as days_since_last_active
    from "loom"."main"."stg_operators"

)

select
    operator_id,
    full_name,
    shift,
    last_active_date,
    days_since_last_active,
    case when days_since_last_active > 90 then false else true end as active_flag
from operators
    );
    
  