-- ============================================================================
--  0118 — OnePrep's own wording back in seven Inferences questions
--
--  0117 reworded claims in Q49, Q59, Q70, Q86, Q89, Q98 and Q100 because no
--  source was found for them. That does not show them to be wrong, so the
--  wording goes back to OnePrep's, and our explanations with it.
--
--  Still corrected, because the sources contradict OnePrep:
--
--   Q59  the paper is from 2020, and the model is the threshold model.
--   Q70  New Comedy is from around 300 BCE, not 200.
--   Q89  the Mexica are not "long-vanished"; Nahuatl is still spoken.
--   Q98  the film's full title, year and country.
--
--  No answer letter changes. Each text replaced occurs once, and a second run
--  changes nothing.
-- ============================================================================

update questions
   set passage = replace(passage,
         $t$An interior designer might reason that the design of a carpet$t$,
         $t$Interior designers respect the fact that the design of a carpet$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q49';

update questions
   set passage = replace(passage,
         $t$can become instrumental in guiding the spatial experience of that same room. On this view, while a carpet pattern$t$,
         $t$becomes instrumental in guiding the spatial experience of that same room. While a carpet pattern$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q49';

update questions
   set passage = replace(passage,
         $t$minuscule shapes tends to bring a person$t$,
         $t$minuscule shapes brings a person$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q49';

update question_keys x
   set explanation = replace(x.explanation,
         $t$while many minuscule shapes tend to bring a person$t$,
         $t$while many minuscule shapes bring a person$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q49';

update question_options x
   set body = replace(x.body,
         $t$Some of those who object to the model's version of agency do not make the model's persuasiveness their main target.$t$,
         $t$Some of those who object to the model's version of agency nonetheless find the model itself difficult to fundamentally overturn.$t$)
  from questions q
 where q.id = x.question_id
   and x.label = 'D'
   and q.source_ref = 'ENG-PRACTICE-INF-Q59';

update question_keys x
   set explanation = replace(x.explanation,
         $t$In other words, some critics object to how the model treats agency and are less concerned with showing that the model is unconvincing.$t$,
         $t$In other words, some critics object to how the model treats agency without putting their effort into showing that the model is unconvincing. That suggests that they find it hard to overturn.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q59';

update questions
   set passage = replace(passage,
         $t$these plays survive mostly in fragments, with only one nearly complete today.$t$,
         $t$these plays have seldom been staged for contemporary audiences.$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q70';

update question_keys x
   set explanation = replace(x.explanation,
         $t$It says only that the two share tropes.$t$,
         $t$The plays are still "seldom" staged.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q70';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The plays survive "mostly in fragments," so most viewers are unlikely to have compared the two forms.$t$,
         $t$Contemporary audiences rarely get to see New Comedy, so they are unlikely to have compared the two forms.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q70';

update questions
   set passage = replace(passage,
         $t$Still, his 1960 canvas 12.04.60, in which black lines spread across a fiery orange, demonstrates$t$,
         $t$Still, a six-foot-wide canvas from 1998, which calls to mind the ornate black-and-orange innards of a volcano, demonstrates$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$that is just as dramatic because it recalls fire.$t$,
         $t$that is just as dramatic because it recalls the inside of a volcano.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The colors described are "searing" and "fiery," not restrained.$t$,
         $t$The colors described are "searing" and like a volcano, not restrained.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The text says nothing about scenes of upheaval, irony or permanence.$t$,
         $t$The volcano is a comparison for the colors. The text says nothing about irony or permanence.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q86';

update questions
   set passage = replace(passage,
         $t$some of the work undertaken by Carrasco$t$,
         $t$much of the work undertaken by Carrasco$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q89';

update questions
   set passage = replace(passage,
         $t$the project also has a long record of collaborating with scholars from present-day Mexico, where Spanish is the most widely spoken language.$t$,
         $t$the project also seeks to understand how twenty-first-century speakers of Spanish respond to the region's remnants of Mexica culture.$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q89';

update question_keys x
   set explanation = replace(x.explanation,
         $t$The other is collaboration with scholars from Mexico, where Spanish is the most widely spoken language. Someone fluent in both languages could help with both.$t$,
         $t$The other is how present-day speakers of Spanish respond to what remains of Mexica culture. Someone fluent in both languages could work on both.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q89';

update questions
   set passage = replace(passage,
         $t$Scenes of a mass demonstration that the Kayapo staged before international television crews signal$t$,
         $t$The opening scenes, depicting an instance when Kayapo chiefs arrived by airplane and visited a large dam, signal$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q98';

update question_options x
   set body = replace(x.body,
         $t$accepted the use of media technologies as a practical means of supporting their cause.$t$,
         $t$allowed the use of video and transportation technologies as logistical necessities.$t$)
  from questions q
 where q.id = x.question_id
   and x.label = 'D'
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update question_keys x
   set explanation = replace(x.explanation,
         $t$and the scenes show the Kayapo demonstrating in front of television crews. This suggests that the Kayapo participants accepted cameras as a practical way to win support for their protest.$t$,
         $t$and the scenes show chiefs being filmed as they travel by airplane. This suggests that the Kayapo participants accepted cameras and airplanes as practical tools while they organized their protest.$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update question_keys x
   set explanation = replace(x.explanation,
         $t$but these scenes show them making use of television,$t$,
         $t$but these scenes show them using technology,$t$)
  from questions q
 where q.id = x.question_id
   and q.source_ref = 'ENG-PRACTICE-INF-Q98';

update questions
   set passage = replace(passage,
         $t$as some researchers have noted that societal concerns, from data privacy to fair access, are gaining$t$,
         $t$as Parisa Gazerani and others have noted that societal concerns, from data privacy to public implications, are gaining$t$)
 where source_ref = 'ENG-PRACTICE-INF-Q100';

update question_options x
   set body = replace(x.body,
         $t$despite the narrower focus that guided earlier approaches.$t$,
         $t$despite the assumptions that guided earlier approaches.$t$)
  from questions q
 where q.id = x.question_id
   and x.label = 'A'
   and q.source_ref = 'ENG-PRACTICE-INF-Q100';

-- All of the wording back, or nothing.
do $check$
declare missing text;
begin
  select string_agg(w.ref || ' ' || w.part, ', ') into missing
    from (values
    ('ENG-PRACTICE-INF-Q49', 'passage',
     $t$Interior designers respect the fact that the design of a carpet$t$),
    ('ENG-PRACTICE-INF-Q49', 'passage',
     $t$becomes instrumental in guiding the spatial experience of that same room. While a carpet pattern$t$),
    ('ENG-PRACTICE-INF-Q49', 'passage',
     $t$minuscule shapes brings a person$t$),
    ('ENG-PRACTICE-INF-Q49', 'explanation',
     $t$while many minuscule shapes bring a person$t$),
    ('ENG-PRACTICE-INF-Q59', 'D',
     $t$Some of those who object to the model's version of agency nonetheless find the model itself difficult to fundamentally overturn.$t$),
    ('ENG-PRACTICE-INF-Q59', 'explanation',
     $t$In other words, some critics object to how the model treats agency without putting their effort into showing that the model is unconvincing. That suggests that they find it hard to overturn.$t$),
    ('ENG-PRACTICE-INF-Q70', 'passage',
     $t$these plays have seldom been staged for contemporary audiences.$t$),
    ('ENG-PRACTICE-INF-Q70', 'explanation',
     $t$The plays are still "seldom" staged.$t$),
    ('ENG-PRACTICE-INF-Q70', 'explanation',
     $t$Contemporary audiences rarely get to see New Comedy, so they are unlikely to have compared the two forms.$t$),
    ('ENG-PRACTICE-INF-Q86', 'passage',
     $t$Still, a six-foot-wide canvas from 1998, which calls to mind the ornate black-and-orange innards of a volcano, demonstrates$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$that is just as dramatic because it recalls the inside of a volcano.$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$The colors described are "searing" and like a volcano, not restrained.$t$),
    ('ENG-PRACTICE-INF-Q86', 'explanation',
     $t$The volcano is a comparison for the colors. The text says nothing about irony or permanence.$t$),
    ('ENG-PRACTICE-INF-Q89', 'passage',
     $t$much of the work undertaken by Carrasco$t$),
    ('ENG-PRACTICE-INF-Q89', 'passage',
     $t$the project also seeks to understand how twenty-first-century speakers of Spanish respond to the region's remnants of Mexica culture.$t$),
    ('ENG-PRACTICE-INF-Q89', 'explanation',
     $t$The other is how present-day speakers of Spanish respond to what remains of Mexica culture. Someone fluent in both languages could work on both.$t$),
    ('ENG-PRACTICE-INF-Q98', 'passage',
     $t$The opening scenes, depicting an instance when Kayapo chiefs arrived by airplane and visited a large dam, signal$t$),
    ('ENG-PRACTICE-INF-Q98', 'D',
     $t$allowed the use of video and transportation technologies as logistical necessities.$t$),
    ('ENG-PRACTICE-INF-Q98', 'explanation',
     $t$and the scenes show chiefs being filmed as they travel by airplane. This suggests that the Kayapo participants accepted cameras and airplanes as practical tools while they organized their protest.$t$),
    ('ENG-PRACTICE-INF-Q98', 'explanation',
     $t$but these scenes show them using technology,$t$),
    ('ENG-PRACTICE-INF-Q100', 'passage',
     $t$as Parisa Gazerani and others have noted that societal concerns, from data privacy to public implications, are gaining$t$),
    ('ENG-PRACTICE-INF-Q100', 'A',
     $t$despite the assumptions that guided earlier approaches.$t$)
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
    raise exception 'Inferences wording not restored: %', missing;
  end if;
end $check$;
