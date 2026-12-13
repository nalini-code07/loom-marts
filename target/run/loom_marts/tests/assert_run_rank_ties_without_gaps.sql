
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Fails if two runs on the same loom and date get different ranks,
-- or if the ranks of a loom skip a number after a tie.
with ties as (

    select loom_id, run_date
    from "loom"."main"."fct_loom_runs"
    group by loom_id, run_date
    having count(distinct run_rank) > 1

),

gaps as (

    select loom_id
    from "loom"."main"."fct_loom_runs"
    group by loom_id
    having max(run_rank) <> count(distinct run_date)

),

expected as (

    select 'R-001' as run_id, 1 as expected_rank
    union all select 'R-002', 2
    union all select 'R-003', 2
    union all select 'R-004', 1
    union all select 'R-005', 2
    union all select 'R-006', 2
    union all select 'R-007', 3

),

wrong_rank as (

    select e.run_id, f.run_rank
    from expected as e
    left join "loom"."main"."fct_loom_runs" as f on e.run_id = f.run_id
    where f.run_rank is distinct from e.expected_rank

)

select 'tie' as problem, loom_id as detail from ties
union all
select 'gap', loom_id from gaps
union all
select 'wrong rank', run_id from wrong_rank
  
  
      
    ) dbt_internal_test