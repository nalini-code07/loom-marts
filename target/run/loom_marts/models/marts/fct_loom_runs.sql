
    

    create  table
      "loom"."main"."fct_loom_runs__dbt_tmp"
  
    
    as (
      select
    run_id,
    loom_id,
    operator_id,
    run_date,
    run_minutes,
    down_minutes,
    rank() over (partition by loom_id order by run_date) as run_rank
from "loom"."main"."stg_loom_runs"
    );
    
  