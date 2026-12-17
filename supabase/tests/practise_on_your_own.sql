-- ============================================================================
--  Practise on your own (0112)
--
--    psql "$DATABASE_URL" -f supabase/tests/practise_on_your_own.sql
--
--  What has to hold:
--
--    * the menu lists topics in both subjects with a count per level, and no
--      half-done set to start with
--    * a set is up to 10 questions of the topic and level asked, from the
--      practice pool only: none of a level test, none of a fixed set; a skill
--      asked gives only that skill
--    * nothing of the answer shows before they answer; after, the right answer
--      and the explanation; marked right and wrong; a second answer changes
--      nothing; a typed answer is marked like a test's
--    * a set left half done is offered to carry on; one left untouched is
--      cleared when they start another; all answered, it is finished
--    * questions they have not met come first; a question of a target test
--      booked for them never shows; a practised question counts as seen
--    * refused: another student's set, a made-up key, no level, an option the
--      question does not have, a topic with nothing in it
--    * the student calls work signed out (by key); the internals and the
--      tables are reachable by nobody
--
--  Every row must read PASS (a SKIP only where the bank has no small topic).
--  Cleans up after itself.
-- ============================================================================

create or replace function public.__as(p uuid, r text default 'authenticated') returns void
language plpgsql as $$
begin
  execute 'reset role';
  perform set_config('request.jwt.claims',
    case when p is null then '' else json_build_object('sub', p::text, 'role', r)::text end, true);
  execute format('set local role %I', r);
end $$;

create or replace function public.__verdict(ok boolean) returns text
language sql as $$ select case when ok then 'PASS' else 'FAIL' end $$;

create or replace function public.__practice_check()
returns table(step text, detail text, expected text, actual text, verdict text)
language plpgsql as $fn$
declare
  t_id  uuid := gen_random_uuid();
  pc    profiles;
  me    profiles;
  other profiles;
  v_pin text; k text; k2 text;
  j jsonb; e jsonb; txt text; n int; m int;
  v_set uuid; v_set2 uuid; v_other_set uuid; v_entry_set uuid;
  v_q uuid; v_right answer_option; v_wrong answer_option;
  v_first uuid[]; v_second uuid[];
  v_sec text; v_skill text; v_lvl difficulty_level; v_booked uuid; v_sess uuid;
  v_entry uuid; v_accepted text;
begin
  insert into auth.users (id, instance_id, aud, role, email, encrypted_password,
                          email_confirmed_at, created_at, updated_at,
                          raw_app_meta_data, raw_user_meta_data)
  values (t_id,'00000000-0000-0000-0000-000000000000','authenticated','authenticated',
          'po.teacher@example.test', crypt('x',gen_salt('bf')), now(),now(),now(),
          '{"provider":"email"}','{"role":"teacher","full_name":"Pat Own"}');
  update profiles set is_active = true where id = t_id;
  pc := create_pc_profile('Pia', 'Own', 'po.pc@example.test');
  perform __as(t_id);
  select * into me    from create_student('Mia', 'Own', pc.id);
  select * into other from create_student('Oli', 'Own', pc.id);
  perform __as(null, 'postgres');
  select s.pin into v_pin from student_pins s where student_id = me.id;
  perform __as(null, 'anon');
  k := student_sign_in(me.display_id, v_pin)->>'key';
  perform __as(null, 'postgres');
  select s.pin into v_pin from student_pins s where student_id = other.id;
  perform __as(null, 'anon');
  k2 := student_sign_in(other.display_id, v_pin)->>'key';

  -- ============ 1. the menu ============
  j := student_practice_menu(k);
  select count(*) filter (where x->>'subject' = 'english'), count(*) filter (where x->>'subject' = 'mathematics')
    into n, m from jsonb_array_elements(j->'topics') x;
  return query select '1 menu'::text, 'topics in both subjects'::text, 'both > 0'::text, n || ' / ' || m,
    __verdict(n > 0 and m > 0);
  select count(*) into n from jsonb_array_elements(j->'topics') x
   where x->>'section' = 'algebra' and (x->>'medium')::int > 0;
  return query select '1 menu'::text, 'algebra has medium questions'::text, '> 0'::text, n::text, __verdict(n > 0);
  return query select '1 menu'::text, 'nothing half done yet'::text, 'null'::text, coalesce(j->>'open', 'null'),
    __verdict(j->'open' is null or jsonb_typeof(j->'open') = 'null');

  -- ============ 2. a set ============
  v_set := student_practice_start(k, 'mathematics', 'algebra', null, 'medium');
  j := student_practice_set(k, v_set);
  n := jsonb_array_length(j->'items');
  return query select '2 set'::text, 'ten questions'::text, '10'::text, n::text, __verdict(n = 10);

  perform __as(null, 'postgres');
  select count(*) into n from practice_items i join questions q on q.id = i.question_id
   where i.set_id = v_set and (q.section <> 'algebra' or q.difficulty <> 'medium');
  return query select '2 set'::text, 'all algebra, all medium'::text, '0 off'::text, n || ' off', __verdict(n = 0);
  select count(*) into n from practice_items i
   where i.set_id = v_set
     and (exists (select 1 from question_set_items qi join question_sets qs on qs.id = qi.set_id
                   where qi.question_id = i.question_id and qs.level is not null)
          or exists (select 1 from fixed_set_items f where f.question_id = i.question_id)
          or not exists (select 1 from question_set_items qi join question_sets qs on qs.id = qi.set_id
                          where qi.question_id = i.question_id and qs.kind = 'practice' and qs.is_active));
  return query select '2 set'::text, 'practice pool only: no level test, no fixed set'::text, '0'::text, n::text, __verdict(n = 0);

  select p.skill into v_skill from practice_pool('mathematics') p
   where p.section = 'algebra' and p.difficulty = 'hard' group by 1 order by count(*) desc limit 1;
  perform __as(null, 'anon');
  v_set2 := student_practice_start(k, 'mathematics', 'algebra', v_skill, 'hard');
  perform __as(null, 'postgres');
  select count(*) into n from practice_items i join questions q on q.id = i.question_id
   where i.set_id = v_set2 and q.skill is distinct from v_skill;
  return query select '2 set'::text, 'a skill asked: only that skill'::text, '0 off'::text, n || ' off', __verdict(n = 0);
  perform __as(null, 'anon');

  -- The second start cleared the first, which had nothing answered.
  perform __as(null, 'postgres');
  select count(*) into n from practice_sets where id = v_set;
  return query select '4 half done'::text, 'a set left untouched is cleared at the next start'::text, '0'::text, n::text, __verdict(n = 0);
  perform __as(null, 'anon');

  -- ============ 3. answering ============
  j := student_practice_set(k, v_set2);
  e := j->'items'->0;
  return query select '3 answer'::text, 'before answering: no answer, no explanation'::text, 'hidden'::text,
    case when (e->>'correct_option') is null and (e->>'accepted') is null and (e->>'explanation') is null then 'hidden' else 'shown' end,
    __verdict((e->>'correct_option') is null and (e->>'accepted') is null and (e->>'explanation') is null);

  -- Find a multiple-choice item, and its key, as the owner.
  perform __as(null, 'postgres');
  select i.position, k2.correct_option, i.question_id into n, v_right, v_q
    from practice_items i join questions q on q.id = i.question_id
    join question_keys k2 on k2.question_id = i.question_id
   where i.set_id = v_set2 and q.answer_kind = 'choice'
   order by i.position limit 1;
  select o.label into v_wrong from question_options o where o.question_id = v_q and o.label <> v_right limit 1;
  perform __as(null, 'anon');

  e := student_practice_answer(k, v_set2, n, v_right, null);
  return query select '3 answer'::text, 'the right option: marked right, with the explanation'::text, 'true, explained'::text,
    (e->>'is_correct') || ', ' || case when e->>'explanation' is not null then 'explained' else 'none' end,
    __verdict((e->>'is_correct')::boolean and (e->>'correct_option') = v_right::text and e ? 'explanation');
  e := student_practice_answer(k, v_set2, n, v_wrong, null);
  return query select '3 answer'::text, 'a second answer changes nothing'::text, v_right::text, e->>'chosen',
    __verdict(e->>'chosen' = v_right::text and (e->>'is_correct')::boolean);

  perform __as(null, 'postgres');
  select i.position, k2.correct_option, i.question_id into m, v_right, v_q
    from practice_items i join questions q on q.id = i.question_id
    join question_keys k2 on k2.question_id = i.question_id
   where i.set_id = v_set2 and q.answer_kind = 'choice' and i.position <> n
   order by i.position limit 1;
  select o.label into v_wrong from question_options o where o.question_id = v_q and o.label <> v_right limit 1;
  perform __as(null, 'anon');
  e := student_practice_answer(k, v_set2, m, v_wrong, null);
  return query select '3 answer'::text, 'a wrong option: marked wrong, the right one shown'::text, 'false, ' || v_right,
    (e->>'is_correct') || ', ' || coalesce(e->>'correct_option', '-'),
    __verdict(not (e->>'is_correct')::boolean and e->>'correct_option' = v_right::text);

  -- A typed answer, on a set made for it.
  perform __as(null, 'postgres');
  select p.question_id, array_to_string(qk.accepted, ',') into v_entry, v_accepted
    from practice_pool('mathematics') p
    join questions q on q.id = p.question_id and q.answer_kind = 'entry'
    join question_keys qk on qk.question_id = p.question_id
   limit 1;
  if v_entry is null then
    return query select '3 answer'::text, 'a typed answer'::text, 'an entry question'::text, 'none in the pool'::text, 'SKIP'::text;
  else
    insert into practice_sets (student_id, subject, section, skill, level)
    select me.id, 'mathematics', q.section, q.skill, q.difficulty from questions q where q.id = v_entry
    returning id into v_entry_set;
    insert into practice_items (set_id, position, question_id) values (v_entry_set, 1, v_entry);
    perform __as(null, 'anon');
    e := student_practice_answer(k, v_entry_set, 1, null, ' ' || split_part(v_accepted, ',', 1) || ' ');
    return query select '3 answer'::text, 'a typed answer, marked like a test''s'::text, 'true'::text, e->>'is_correct',
      __verdict((e->>'is_correct')::boolean and e->>'accepted' is not null);
    j := student_practice_set(k, v_entry_set);
    return query select '4 half done'::text, 'every question answered: finished'::text, 'finished'::text,
      case when j->>'finished_at' is not null then 'finished' else 'open' end, __verdict(j->>'finished_at' is not null);
  end if;
  perform __as(null, 'anon');

  -- ============ 4. half done ============
  j := student_practice_menu(k);
  return query select '4 half done'::text, 'the half-done set is offered'::text, v_set2::text || ' 2/10',
    coalesce(j->'open'->>'id', '-') || ' ' || coalesce(j->'open'->>'answered', '-') || '/' || coalesce(j->'open'->>'total', '-'),
    __verdict(j->'open'->>'id' = v_set2::text and (j->'open'->>'answered')::int = 2 and (j->'open'->>'total')::int = 10);
  v_set := student_practice_start(k, 'mathematics', 'algebra', null, 'medium');
  perform __as(null, 'postgres');
  select count(*) into n from practice_sets where id = v_set2;
  return query select '4 half done'::text, 'starting another keeps a half-done one'::text, '1'::text, n::text, __verdict(n = 1);

  -- ============ 5. what shows ============
  select array_agg(question_id) into v_first from practice_items where set_id = v_set;
  -- Answer the whole set, then ask for the same topic again.
  perform __as(null, 'anon');
  for n in 1..10 loop
    perform __as(null, 'postgres');
    select q.answer_kind, i.question_id into txt, v_q from practice_items i join questions q on q.id = i.question_id
     where i.set_id = v_set and i.position = n;
    select o.label into v_right from question_options o where o.question_id = v_q order by o.label limit 1;
    perform __as(null, 'anon');
    if txt = 'entry' then perform student_practice_answer(k, v_set, n, null, '1');
    else perform student_practice_answer(k, v_set, n, v_right, null); end if;
  end loop;
  j := student_practice_set(k, v_set);
  return query select '4 half done'::text, 'ten answered: the set is finished'::text, 'finished'::text,
    case when j->>'finished_at' is not null then 'finished' else 'open' end, __verdict(j->>'finished_at' is not null);
  v_set := student_practice_start(k, 'mathematics', 'algebra', null, 'medium');
  perform __as(null, 'postgres');
  select array_agg(question_id) into v_second from practice_items where set_id = v_set;
  select count(*) into n from unnest(v_second) q where q = any(v_first);
  return query select '5 shows'::text, 'the same topic again: new questions first'::text, '0 repeated'::text, n || ' repeated',
    __verdict(n = 0);
  return query select '5 shows'::text, 'a practised question counts as seen'::text, 'seen'::text,
    case when student_has_seen(me.id, v_first[1]) then 'seen' else 'not seen' end, __verdict(student_has_seen(me.id, v_first[1]));

  -- A small topic, with one of its questions booked in a target test for them.
  select p.section, p.skill, p.difficulty into v_sec, v_skill, v_lvl
    from practice_pool('mathematics') p
   where not student_has_seen(me.id, p.question_id)
   group by 1, 2, 3 having count(*) between 2 and 10
   order by count(*) limit 1;
  if v_sec is null then
    return query select '5 shows'::text, 'a booked target test''s question never shows'::text, 'a small topic'::text, 'none'::text, 'SKIP'::text;
  else
    select p.question_id into v_booked from practice_pool('mathematics') p
     where p.section = v_sec and p.skill = v_skill and p.difficulty = v_lvl limit 1;
    insert into sessions (teacher_id, student_id, subject, scheduled_at, mode)
    values (t_id, me.id, 'mathematics', now() + interval '2 days', 'targeted') returning id into v_sess;
    insert into targeted_tests (session_id, subject, section, skill, skills, set_size, overall_seconds)
    values (v_sess, 'mathematics', v_sec, v_skill, array[v_skill], 1, 600);
    insert into targeted_set_items (session_id, position, question_id) values (v_sess, 1, v_booked);
    perform __as(null, 'anon');
    v_set := student_practice_start(k, 'mathematics', v_sec, v_skill, v_lvl);
    perform __as(null, 'postgres');
    select count(*) into n from practice_items where set_id = v_set and question_id = v_booked;
    select count(*) into m from practice_items where set_id = v_set;
    return query select '5 shows'::text, 'a booked target test''s question never shows'::text, '0 of ' || m, n || ' of ' || m,
      __verdict(n = 0 and m > 0);
  end if;

  -- ============ 6. refusals ============
  perform __as(null, 'anon');
  v_other_set := student_practice_start(k2, 'english', 'craft_and_structure', null, 'easy');
  begin j := student_practice_set(k, v_other_set); txt := 'read';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'another student''s set'::text, 'no such practice set'::text, txt,
    __verdict(txt = 'no such practice set');
  begin perform student_practice_answer(k, v_other_set, 1, 'A', null); txt := 'answered';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'answering another student''s set'::text, 'no such practice set'::text, txt,
    __verdict(txt = 'no such practice set');
  begin perform student_practice_menu('made-up'); txt := 'read';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'a made-up key'::text, 'signed out'::text, txt, __verdict(txt = 'signed out');
  begin perform student_practice_start(k, 'mathematics', 'algebra', null, null); txt := 'started';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'no level'::text, 'pick a level'::text, txt, __verdict(txt = 'pick a level');
  begin perform student_practice_start(k, 'mathematics', 'nonsense', null, 'easy'); txt := 'started';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'a topic with nothing in it'::text, 'nothing to practise…'::text, txt,
    __verdict(txt like 'nothing to practise%');

  perform __as(null, 'postgres');
  select i.position, i.question_id into n, v_q from practice_items i join questions q on q.id = i.question_id
   where i.set_id = v_other_set and q.answer_kind = 'choice'
     and (select count(*) from question_options o where o.question_id = q.id) < 4
   limit 1;
  perform __as(null, 'anon');
  if n is null then
    return query select '6 refused'::text, 'an option the question does not have'::text, 'a 3-option question'::text, 'none'::text, 'SKIP'::text;
  else
    begin perform student_practice_answer(k2, v_other_set, n, 'D', null); txt := 'answered';
    exception when others then txt := sqlerrm; end;
    return query select '6 refused'::text, 'an option the question does not have'::text, 'not one of the options'::text, txt,
      __verdict(txt like '%not one of the options');
  end if;
  begin perform student_practice_answer(k2, v_other_set, 1, null, null); txt := 'answered';
  exception when others then txt := sqlerrm; end;
  return query select '6 refused'::text, 'no answer'::text, 'pick an answer / type an answer'::text, txt,
    __verdict(txt in ('pick an answer', 'type an answer'));

  -- ============ 7. grants ============
  perform __as(null, 'postgres');
  for txt in select unnest(array['student_practice_menu(text)', 'student_practice_start(text,text,text,text,difficulty_level)',
                                 'student_practice_set(text,uuid)', 'student_practice_answer(text,uuid,integer,answer_option,text)']) loop
    return query select '7 grants'::text, txt || ' — signed out too'::text, 'anon'::text,
      (case when has_function_privilege('anon', 'public.' || txt, 'execute') then 'anon' else 'nobody' end),
      __verdict(has_function_privilege('anon', 'public.' || txt, 'execute'));
  end loop;
  for txt in select unnest(array['practice_pool(text)', 'practice_item_json(uuid,integer)', 'student_has_seen(uuid,uuid)']) loop
    return query select '7 grants'::text, txt || ' — nobody'::text, 'nobody'::text,
      (case when has_function_privilege('anon', 'public.' || txt, 'execute')
              or has_function_privilege('authenticated', 'public.' || txt, 'execute') then 'someone' else 'nobody' end),
      __verdict(not has_function_privilege('anon', 'public.' || txt, 'execute')
                and not has_function_privilege('authenticated', 'public.' || txt, 'execute'));
  end loop;
  return query select '7 grants'::text, 'the tables — nobody reads them directly'::text, 'nobody'::text,
    (case when has_table_privilege('anon', 'public.practice_items', 'select')
            or has_table_privilege('authenticated', 'public.practice_sets', 'select') then 'someone' else 'nobody' end),
    __verdict(not has_table_privilege('anon', 'public.practice_items', 'select')
              and not has_table_privilege('authenticated', 'public.practice_sets', 'select'));

  -- Cleanup.
  delete from practice_sets where student_id in (me.id, other.id);
  delete from sessions where teacher_id = t_id;
  delete from student_login_keys where student_id in (me.id, other.id);
  delete from profiles where id in (me.id, other.id, t_id, pc.id);
  delete from auth.users where id = t_id;
end $fn$;

select * from public.__practice_check();

drop function public.__practice_check();
drop function public.__verdict(boolean);
drop function public.__as(uuid, text);
