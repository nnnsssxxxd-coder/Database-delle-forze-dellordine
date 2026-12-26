-- Read-only release diagnostics for the two-Corps training site.
-- Run manually in Supabase SQL Editor. This file contains SELECT statements only.
-- Scope is deliberately limited to carabinieri and finanza.

-- 1) Active rows and normalized distinct prompts, globally.
with all_questions as (
  select 'general' as family, service_branch, prompt
  from public.quiz_questions where active is true
  union all
  select 'department', service_branch, prompt
  from public.department_questions where active is true
  union all
  select 'vehicle', c.service_branch, q.prompt
  from public.vehicle_brevetto_question_bank q
  join public.vehicle_brevetto_catalog c on c.id = q.vehicle_id
  where q.active is true and c.active is true
),
normalized as (
  select family, service_branch,
         lower(regexp_replace(trim(prompt), '\\s+', ' ', 'g')) as normalized_prompt
  from all_questions
)
select count(*) as active_rows,
       count(distinct normalized_prompt) as globally_distinct_prompts
from normalized;

-- 2) Distinct prompts and row counts by family and Corps.
with all_questions as (
  select 'general' as family, service_branch, prompt
  from public.quiz_questions where active is true
  union all
  select 'department', service_branch, prompt
  from public.department_questions where active is true
  union all
  select 'vehicle', c.service_branch, q.prompt
  from public.vehicle_brevetto_question_bank q
  join public.vehicle_brevetto_catalog c on c.id = q.vehicle_id
  where q.active is true and c.active is true
)
select family, service_branch, count(*) as active_rows,
       count(distinct lower(regexp_replace(trim(prompt), '\\s+', ' ', 'g'))) as distinct_prompts
from all_questions
group by family, service_branch
order by family, service_branch;

-- 3) Active department and vehicle catalogs.
select service_branch, count(*) filter (where active) as active_departments
from public.department_catalog
group by service_branch
order by service_branch;

select service_branch, count(*) filter (where active) as active_vehicles
from public.vehicle_brevetto_catalog
group by service_branch
order by service_branch;

-- 4) Structural quality of active question records.
select 'general' as family, service_branch,
       count(*) filter (
         where jsonb_typeof(options) <> 'array'
            or jsonb_array_length(options) <> 4
            or correct_index not between 0 and 3
            or length(trim(coalesce(explanation, ''))) < 40
       ) as structurally_invalid
from public.quiz_questions
where active is true
group by service_branch
union all
select 'department', service_branch,
       count(*) filter (
         where jsonb_typeof(options) <> 'array'
            or jsonb_array_length(options) <> 4
            or correct_index not between 0 and 3
            or length(trim(coalesce(explanation, ''))) < 40
       )
from public.department_questions
where active is true
group by service_branch
union all
select 'vehicle', c.service_branch,
       count(*) filter (
         where jsonb_typeof(q.options) <> 'array'
            or jsonb_array_length(q.options) <> 4
            or q.correct_index not between 0 and 3
            or length(trim(coalesce(q.explanation, ''))) < 40
            or coalesce(q.source_url, '') !~ '^https://'
            or length(trim(coalesce(q.source_note, ''))) < 40
       )
from public.vehicle_brevetto_question_bank q
join public.vehicle_brevetto_catalog c on c.id = q.vehicle_id
where q.active is true and c.active is true
group by c.service_branch
order by family, service_branch;

-- 5) Vehicle category distribution; expected 30 physics, 40 technical, 30 regulations per vehicle.
select c.service_branch, q.vehicle_id,
       count(*) filter (where q.category = 'physics') as physics,
       count(*) filter (where q.category = 'technical') as technical,
       count(*) filter (where q.category = 'regulations') as regulations,
       count(*) as total
from public.vehicle_brevetto_question_bank q
join public.vehicle_brevetto_catalog c on c.id = q.vehicle_id
where q.active is true and c.active is true
group by c.service_branch, q.vehicle_id
order by c.service_branch, q.vehicle_id;
