with r as (select q.source_ref, md5(concat_ws('|',q.subject,q.section,q.passage,q.passage_underline,q.image_url,q.stem,q.difficulty,q.difficulty_rationale,q.status,q.skill,q.answer_kind,
 (select string_agg(o.label||':'||o.body,'~' order by o.label) from question_options o where o.question_id=q.id),
 (select (to_jsonb(k)-'question_id'-'id'-'created_at'-'updated_at')::text from question_keys k where k.question_id=q.id))) h
 from questions q where q.source_ref like 'ENG-PRACTICE-COE-Q%')
select 1 grp, count(*), md5(string_agg(h,',' order by source_ref)) from r group by 1;
