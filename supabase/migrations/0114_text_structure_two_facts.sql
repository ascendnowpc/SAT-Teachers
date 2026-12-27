-- ============================================================================
--  0114 — two Text Structure and Purpose facts
--
--  Two corrections to the OnePrep questions that 0113 added:
--
--   Q41  The first dig for a Channel tunnel began in 1881 and was stopped
--        in 1882. No construction was begun in 1875 and given up in 1876.
--   Q111 "Preparation" is from Rosemary and Pansies (1909), which was
--        published as by Effie Smith. Whether that is Effie Waller Smith
--        is disputed, so the line now names the poet as the book does.
--
--  Neither changes an answer. Each text replaced occurs once, and a second
--  run changes nothing.
-- ============================================================================

update questions
   set passage = replace(passage,
         $t$Then, in 1875, England and France began constructing a Channel train system, only to abandon the project in 1876.$t$,
         $t$Then, in 1881, English and French companies began digging a railway tunnel under the Channel, only to abandon the project in 1882.$t$)
 where source_ref = 'ENG-PRACTICE-TSP-Q41';

update question_keys k
   set explanation = replace(k.explanation,
         $t$the project begun in 1875 and abandoned in 1876$t$,
         $t$the dig begun in 1881 and abandoned in 1882$t$)
  from questions q
 where q.id = k.question_id
   and q.source_ref = 'ENG-PRACTICE-TSP-Q41';

update questions
   set passage = replace(passage,
         $t$This text is adapted from Effie Waller Smith's 1909 poem "Preparation."$t$,
         $t$This text is adapted from Effie Smith's 1909 poem "Preparation."$t$)
 where source_ref = 'ENG-PRACTICE-TSP-Q111';

-- Both corrections in, or nothing.
do $check$
begin
  if not exists (
       select 1 from questions q join question_keys k on k.question_id = q.id
        where q.source_ref = 'ENG-PRACTICE-TSP-Q41'
          and q.passage like '%Then, in 1881, English and French companies began digging%abandon the project in 1882.'
          and q.passage not like '%1875%' and q.passage not like '%1876%'
          and k.explanation like '%the dig begun in 1881 and abandoned in 1882%'
          and k.explanation not like '%1875%' and k.explanation not like '%1876%') then
    raise exception 'Q41: the Channel tunnel dates were not corrected';
  end if;
  if not exists (
       select 1 from questions
        where source_ref = 'ENG-PRACTICE-TSP-Q111'
          and passage like 'This text is adapted from Effie Smith''s 1909 poem "Preparation."%'
          and passage not like '%Waller%') then
    raise exception 'Q111: the poet''s name was not corrected';
  end if;
end $check$;
