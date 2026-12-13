
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Fails if active_flag is not a real boolean, or if the 90-day boundry is wrong:
-- 2024-04-01 (90 days before 2024-06-30) must be active, 2024-03-31 (91 days) must not.
with expected as (

    select date '2024-04-01' as last_active_date, true as expected_flag
    union all select '2024-03-31', false
    union all select '2024-06-30', true
    union all select '2024-01-15', false

),

not_boolean as (

    select operator_id, typeof(active_flag) as detail 
    from "loom"."main"."dim_operators"
    where typeof(active_flag) <> 'BOOLEAN'

),

wrong_flag as (

    select o.operator_id, cast(o.active_flag as varchar) as detail
    from expected as e
    left join "loom"."main"."dim_operators" as o on e.last_active_date = o.last_active_date
    where o.active_flag is distinct from e.expected_flag

)

select 'not boolean' as problem, operator_id, detail from not_boolean
union all
select 'wrong flag', operator_id, detail from wrong_flag
  
  
      
    ) dbt_internal_test