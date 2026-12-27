-- ============================================================================
--  0117 — claims in seven Inferences questions that had no source
--
--  Corrections to the OnePrep questions that 0116 added, where a claim could
--  not be confirmed or the key went further than the text:
--
--   Q49  how carpet patterns move people: now one designer's reasoning, not
--        an accepted fact.
--   Q59  D now says only what the text supports about the critics.
--   Q70  New Comedy "seldom staged" had no source. The plays do survive
--        mostly in fragments, with one nearly complete.
--   Q86  the made-up volcano canvas is now a real one, 12.04.60 (1960).
--   Q89  the project's second strand is now its work with scholars from
--        Mexico.
--   Q98  the airplane scene had no source. The demonstration in front of
--        television crews is documented; D now fits it.
--   Q100 what Parisa Gazerani wrote could not be read, so no one is named.
--
--  No answer letter changes. Each text replaced occurs once, and a second run
--  changes nothing.
-- ============================================================================

update questions
   set passage = replace(passage,
         $t$Interior designers recognize that the design of a carpet$t$,
         $t$An interior designer might reason that the design of a carpet$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q49';

update questions
   set passage = replace(passage,
         $t$of that same room. While a carpet pattern$t$,
         $t$of that same room. On this view, while a carpet pattern$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q49';

update question_options x
   set body = replace(x.body,
         $t$Some of those who object to the model's version of agency nonetheless find the model itself difficult to fundamentally overturn.$t$,
         $t$Some of those who object to the model's version of agency do not make the model's persuasiveness their main target.$t$)
  from questions q
 where q.id = x.question_id
   and x.label = 'D'
   and q.source_ref = 'ENG-PRACTICE-INF-Q59';

update question_keys x
   set explanation = replace(x.explanation,
         $t$In other words, some critics object to how the model treats agency without putting their effort into showing that the model is unconvincing. That suggests that they find it hard to overturn.$t$,
         $t$In other words, some critics object to how the model treats agency and are less concerned with showing that the model is unconvincing.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q59';

update questions
   set passage = replace(passage,
         $t$these plays have seldom been staged for contemporary audiences.$t$,
         $t$these plays survive mostly in fragments, with only one nearly complete today.$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q70';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The plays are still "seldom" staged.$t$,
         $t$It says only that the two share tropes.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q70';

update question_keys x
   set explanation = replace(x.explanation,
         $t$Contemporary audiences rarely get to see New Comedy, so they are unlikely to have compared the two forms.$t$,
         $t$The plays survive "mostly in fragments," so most viewers are unlikely to have compared the two forms.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q70';

update questions
   set passage = replace(passage,
         $t$Still, a canvas that calls to mind the ornate black-and-orange innards of a volcano would demonstrate that Zao's$t$,
         $t$Still, his 1960 canvas 12.04.60, in which black lines spread across a fiery orange, demonstrates that Zao's$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$that is just as dramatic because it recalls the inside of a volcano.$t$,
         $t$that is just as dramatic because it recalls fire.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The colors described are "searing" and like a volcano, not restrained.$t$,
         $t$The colors described are "searing" and "fiery," not restrained.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The volcano is a comparison for the colors. The text says nothing about irony or permanence.$t$,
         $t$The text says nothing about scenes of upheaval, irony or permanence.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update questions
   set passage = replace(passage,
         $t$the project is also concerned with how people in present-day Mexico, most of them speakers of Spanish, respond to the region's Mexica heritage.$t$,
         $t$the project also has a long record of collaborating with scholars from present-day Mexico, where Spanish is the most widely spoken language.$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q89';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The other is how people in present-day Mexico, mostly Spanish speakers, respond to that heritage. Someone fluent in both languages could work on both.$t$,
         $t$The other is collaboration with scholars from Mexico, where Spanish is the most widely spoken language. Someone fluent in both languages could help with both.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q89';

update questions
   set passage = replace(passage,
         $t$Scenes depicting Kayapo chiefs who travel by airplane and visit a large existing dam signal that Kayapo participants$t$,
         $t$Scenes of a mass demonstration that the Kayapo staged before international television crews signal that Kayapo participants$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q98';

update question_options x
   set body = replace(x.body,
         $t$allowed the use of video and transportation technologies as logistical necessities.$t$,
         $t$accepted the use of media technologies as a practical means of supporting their cause.$t$)
  from questions q
 where q.id = x.question_id
   and x.label = 'D'
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update question_keys x
   set explanation = replace(x.explanation,
         $t$and the scenes show chiefs being filmed as they travel by airplane. This suggests that the Kayapo participants accepted cameras and airplanes as practical tools while they organized their protest.$t$,
         $t$and the scenes show the Kayapo demonstrating in front of television crews. This suggests that the Kayapo participants accepted cameras as a practical way to win support for their protest.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update question_keys x
   set explanation = replace(x.explanation,
         $t$but these scenes show them using technology,$t$,
         $t$but these scenes show them making use of television,$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update questions
   set passage = replace(passage,
         $t$as Parisa Gazerani and others have noted that societal concerns, from data privacy to public implications, are gaining$t$,
         $t$as some researchers have noted that societal concerns, from data privacy to fair access, are gaining$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q100';

-- Every correction in, or nothing.
do $check$
declare missing text;
begin
  select string_agg(w.ref || ' ' || w.part, ', ') into missing
    from (values
    ('ENG-PRACTICE-INF-Q49', 'passage',
     $t$An interior designer might reason that the design of a carpet$t$),
    ('ENG-PRACTICE-INF-Q49', 'passage',
     $t$of that same room. On this view, while a carpet pattern$t$),
    ('ENG-PRACTICE-INF-Q59', 'D',
     $t$Some of those who object to the model's version of agency do not make the model's persuasiveness their main target.$t$),
    ('ENG-PRACTICE-INF-Q59', 'explanation',
     $t$In other words, some critics object to how the model treats agency and are less concerned with showing that the model is unconvincing.$t$),
    ('ENG-PRACTICE-INF-Q70', 'passage',
     $t$these plays survive mostly in fragments, with only one nearly complete today.$t$),
    ('ENG-PRACTICE-INF-Q70', 'explanation',
     $t$It says only that the two share tropes.$t$),
    ('ENG-PRACTICE-INF-Q70', 'explanation',
     $t$The plays survive "mostly in fragments," so most viewers are unlikely to have compared the two forms.$t$),
    ('ENG-PRACTICE-INF-Q86', 'passage',
     $t$Still, his 1960 canvas 12.04.60, in which black lines spread across a fiery orange, demonstrates that Zao's$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$that is just as dramatic because it recalls fire.$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$The colors described are "searing" and "fiery," not restrained.$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$The text says nothing about scenes of upheaval, irony or permanence.$t$),
    ('ENG-PRACTICE-INF-Q89', 'passage',
     $t$the project also has a long record of collaborating with scholars from present-day Mexico, where Spanish is the most widely spoken language.$t$),
    ('ENG-PRACTICE-INF-Q89', 'explanation',
     $t$The other is collaboration with scholars from Mexico, where Spanish is the most widely spoken language. Someone fluent in both languages could help with both.$t$),
    ('ENG-PRACTICE-INF-Q98', 'passage',
     $t$Scenes of a mass demonstration that the Kayapo staged before international television crews signal that Kayapo participants$t$),
    ('ENG-PRACTICE-INF-Q98', 'D',
     $t$accepted the use of media technologies as a practical means of supporting their cause.$t$),
    ('ENG-PRACTICE-INF-Q98', 'explanation',
     $t$and the scenes show the Kayapo demonstrating in front of television crews. This suggests that the Kayapo participants accepted cameras as a practical way to win support for their protest.$t$),
    ('ENG-PRACTICE-INF-Q98', 'explanation',
     $t$but these scenes show them making use of television,$t$),
    ('ENG-PRACTICE-INF-Q100', 'passage',
     $t$as some researchers have noted that societal concerns, from data privacy to fair access, are gaining$t$)
    ) as w(ref, part, body)
   where not exists (
     select 1
       from questions q
       join question_keys k on k.question_id = q.id
      where q.source_ref = w.ref
        and position(w.body in case w.part
              when 'passage'     then q.passage
              when 'explanation' then k.explanation
              else (select o.body from question_options o
                     where o.question_id = q.id and o.label::text = w.part)
            end) > 0);
  if missing is not null then
    raise exception 'Inferences corrections not made: %', missing;
  end if;
end $check$;
