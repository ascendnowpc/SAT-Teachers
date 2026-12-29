-- ============================================================================
--  0123 — Command of Evidence Q52 for the practice pool
--
--  One hard question that 0121 and 0122 left out. The passage and the last
--  two rows of its table were cut off in the first screenshot; a second
--  one, scrolled down, was sent in December 2026.
--
--  WHAT IS STILL LEFT OUT. Q11, Q21, Q31 and Q41 have not been sent.
--
--  WHAT GOES WHERE is as in 0121. The table is redrawn as a picture.
--
--  CORRECTIONS. None: OnePrep's wording, numbers and answer are kept.
--
--  Re-runnable like every content migration here: seed_bank_item upserts by
--  source_ref, and a question already in the pool keeps its place.
-- ============================================================================

do $seed$
begin

-- Q52 · Erosion rates by climate type
perform seed_bank_item(
  'ENG-PRACTICE-COE-Q52', 'information_and_ideas',
  'The table lists temperature ranges and erosion rates for several climate types. Despite their different temperature ranges, a climate type whose listed temperatures are entirely above 0°C can have the same erosion rate as a climate type whose listed range extends below 0°C, since ______',
  null,
  'Which choice most effectively uses accurate information from the table to complete the statement?',
  'hard', 'OnePrep rates this hard: 52% of its users answer it correctly, in 1:52 on average; the middle half of correct answers take 1:16 to 2:37.',
  '[
    {"label": "A", "body": "a temperate region could experience an erosion rate of 200 t/km²/yr, as could a tropical region."},
    {"label": "B", "body": "a temperate region could experience an erosion rate of 200 t/km²/yr, as could an alpine or polar region."},
    {"label": "C", "body": "an alpine or polar region could experience an erosion rate of 800 t/km²/yr, as could an arctic region."},
    {"label": "D", "body": "an alpine or polar region could experience an erosion rate of 800 t/km²/yr, as could a tropical region."}]'::jsonb,
  'D', 'Why D is correct: The statement needs one climate type that is always above 0°C and one that goes below 0°C, and both must be able to have the same erosion rate. Tropical regions are always above 0°C (20°C to 30°C), and their erosion rate is 200 to 1,000+. Alpine and polar regions go below 0°C (–30°C to 5°C), and their erosion rate is 500 to 5,000+. The rate of 800 fits both ranges.

Why the others are wrong
A: Both types can have a rate of 200, but neither one goes below 0°C. The temperate range starts at 0°C, and the tropical range starts at 20°C.
B: This does not match the table. The erosion rate for alpine and polar regions starts at 500, so it cannot be 200.
C: Both types can have a rate of 800, but both go below 0°C. The statement also needs a type that is always above 0°C.',
  'published', 'command_of_evidence',
  'english', '/question-figures/eng/ENG-PRACTICE-COE-Q52.png');

end $seed$;

-- --------------------------------------------------------------- pace ----
update questions
   set target_seconds = case difficulty
                          when 'easy'   then 55
                          when 'medium' then 75
                          when 'hard'   then 100
                        end
 where source_ref like 'ENG-PRACTICE-COE-Q%';

-- --------------------------------------------------- into the pool ----
-- After whatever the pool already holds, in OnePrep's order. A question
-- already there keeps its position, so a second run changes nothing.
with pool as (
  select id from question_sets
   where subject = 'english' and kind = 'practice' and is_active
),
refs as (
  select r.ref, r.ord
    from unnest(array[
    'ENG-PRACTICE-COE-Q52'
    ]) with ordinality as r(ref, ord)
),
fresh as (
  select q.id, r.ord
    from refs r
    join questions q on q.source_ref = r.ref
   where not exists (
     select 1 from question_set_items i, pool p
      where i.set_id = p.id and i.question_id = q.id)
)
insert into question_set_items (set_id, question_id, position)
select p.id, f.id,
       coalesce((select max(position) from question_set_items i where i.set_id = p.id), 0)
         + row_number() over (order by f.ord)
  from fresh f, pool p;

-- In the pool, or nothing.
do $check$
declare n int;
begin
  select count(*) into n
    from question_set_items i
    join question_sets qs on qs.id = i.set_id
    join questions q      on q.id = i.question_id
   where qs.subject = 'english' and qs.kind = 'practice' and qs.is_active
     and q.source_ref = any (array[
    'ENG-PRACTICE-COE-Q52'
     ])
     and q.skill = 'command_of_evidence'
     and q.status = 'published';
  if n <> 1 then
    raise exception 'Command of Evidence practice questions (Q52): % of 1 in the English pool', n;
  end if;
end $check$;
