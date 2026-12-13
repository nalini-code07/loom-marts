select
    run_id,
    loom_id,
    operator_id,
    run_date,
    run_minutes,
    down_minutes,
    rank() over (partition by loom_id order by run_date) as run_rank
from {{ ref('stg_loom_runs') }}
-- Ranks loom runs by run date for each loom.