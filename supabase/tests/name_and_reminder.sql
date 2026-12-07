-- ============================================================================
--  The student's own name, and the PC's monthly reminder (0110)
--
--    psql "$DATABASE_URL" -f supabase/tests/name_and_reminder.sql
--
--  What has to hold:
--
--    * the student sets their name by their key: trimmed, spaces collapsed;
--      their Student ID does not change, and they still sign in with it
--    * refused: one letter, no letters, over 80, a made-up key
--    * the reminder lists an active PC with the students who have done a
--      check-in, and when each one's report last went to the parent; not a
--      student with nothing done, not another PC's
--    * reminded this month, the PC is not listed again; a failure is
--    * off, nobody is listed; only an admin turns it off or reads it
--    * the internal functions are reachable by nobody
--
--  Every row must read PASS. Leaves the reminder on and cleans up after itself.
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

create or replace function public.__name_check()
returns table(step text, detail text, expected text, actual text, verdict text)
language plpgsql as $fn$
declare
  t_id  uuid := gen_random_uuid();
  ad_id uuid := gen_random_uuid();
  pc    profiles;
  pc2   profiles;
  done_s profiles; idle_s profiles; other_s profiles;
  v_pin text; k text; j jsonb; e jsonb; txt text; n int; was_id text;
begin
  insert into auth.users (id, instance_id, aud, role, email, encrypted_password,
                          email_confirmed_at, created_at, updated_at,
                          raw_app_meta_data, raw_user_meta_data)
  values (t_id,'00000000-0000-0000-0000-000000000000','authenticated','authenticated',
          'nr.teacher@example.test', crypt('x',gen_salt('bf')), now(),now(),now(),
          '{"provider":"email"}','{"role":"teacher","full_name":"Nia Remind"}'),
         (ad_id,'00000000-0000-0000-0000-000000000000','authenticated','authenticated',
          'nr.admin@example.test', crypt('x',gen_salt('bf')), now(),now(),now(),
          '{"provider":"email"}','{"role":"teacher","full_name":"Ada Remind"}');
  update profiles set is_active = true where id = t_id;
  update profiles set role = 'admin', is_active = true where id = ad_id;
  pc  := create_pc_profile('Pia', 'Remind', 'nr.pc@example.test');
  pc2 := create_pc_profile('Oto', 'Remind', 'nr.pc2@example.test');
  perform __as(t_id);
  select * into done_s  from create_student('Dana', 'Remind', pc.id);
  select * into idle_s  from create_student('Ivo', 'Remind', pc.id);
  select * into other_s from create_student('Omar', 'Remind', pc2.id);
  perform __as(null, 'postgres');
  insert into sessions (teacher_id, student_id, subject, scheduled_at, status, ended_at)
  values (t_id, done_s.id, 'english', now() - interval '10 days', 'completed', now() - interval '10 days');
  insert into parent_report_emails (student_id, sent_by, sent_to, subjects, status)
  values (done_s.id, pc.id, 'parent@example.test', array['english'], 'sent');
  update pc_reminder_policy set enabled = true;
  delete from pc_report_reminders where pc_id in (pc.id, pc2.id);

  select s.pin into v_pin from student_pins s where student_id = done_s.id;
  was_id := done_s.display_id;

  -- ============ 1. the name ============
  perform __as(null, 'anon');
  k := student_sign_in(done_s.display_id, v_pin)->>'key';
  j := student_set_name(k, '   Dana   Maria  Remind ');
  return query select '1 name'::text, 'set by the student: trimmed, spaces collapsed'::text, 'Dana Maria Remind'::text,
    j->>'full_name', __verdict(j->>'full_name' = 'Dana Maria Remind');
  j := student_home(k);
  return query select '1 name'::text, 'their home reads it; the Student ID is the same'::text, 'Dana Maria Remind, ' || was_id,
    concat(j->'student'->>'full_name', ', ', j->'student'->>'display_id'),
    __verdict(j->'student'->>'full_name' = 'Dana Maria Remind' and j->'student'->>'display_id' = was_id);
  begin j := student_sign_in(was_id, v_pin); txt := case when j ? 'key' then 'signed in' else 'refused' end;
  exception when others then txt := 'refused'; end;
  return query select '1 name'::text, 'and they still sign in with it'::text, 'signed in'::text, txt, __verdict(txt = 'signed in');

  -- ============ 2. refusals ============
  begin perform student_set_name(k, 'D'); txt := 'kept';
  exception when others then txt := sqlerrm; end;
  return query select '2 refused'::text, 'one letter'::text, 'refused'::text, txt, __verdict(txt like 'a name is 2 to 80%');
  begin perform student_set_name(k, '12345'); txt := 'kept';
  exception when others then txt := sqlerrm; end;
  return query select '2 refused'::text, 'no letters'::text, 'refused'::text, txt, __verdict(txt like 'a name has letters%');
  begin perform student_set_name(k, repeat('a', 81)); txt := 'kept';
  exception when others then txt := sqlerrm; end;
  return query select '2 refused'::text, 'over 80'::text, 'refused'::text, txt, __verdict(txt like 'a name is 2 to 80%');
  begin perform student_set_name('not-a-key', 'Someone'); txt := 'kept';
  exception when others then txt := sqlerrm; end;
  return query select '2 refused'::text, 'a made-up key'::text, 'signed out'::text, txt, __verdict(txt = 'signed out');

  -- ============ 3. the reminder ============
  perform __as(null, 'postgres');
  j := pc_reminders_due();
  select x into e from jsonb_array_elements(j) x where (x->>'pc_id')::uuid = pc.id;
  return query select '3 reminder'::text, 'the PC, with the student who has done a check-in'::text, 'Dana Maria Remind, sent'::text,
    concat(e->'students'->0->>'full_name', ', ', case when e->'students'->0->>'last_sent' is not null then 'sent' else 'never' end),
    __verdict(jsonb_array_length(e->'students') = 1 and e->'students'->0->>'full_name' = 'Dana Maria Remind'
              and e->'students'->0->>'last_sent' is not null);
  select count(*) into n from jsonb_array_elements(j) x where (x->>'pc_id')::uuid = pc2.id;
  return query select '3 reminder'::text, 'not a PC whose students have done nothing'::text, '0'::text, n::text, __verdict(n = 0);

  perform pc_reminder_mark(pc.id, 1, 'mailbox full');
  select count(*) into n from jsonb_array_elements(pc_reminders_due()) x where (x->>'pc_id')::uuid = pc.id;
  return query select '3 reminder'::text, 'a failed send is tried again'::text, '1'::text, n::text, __verdict(n = 1);
  perform pc_reminder_mark(pc.id, 1);
  select count(*) into n from jsonb_array_elements(pc_reminders_due()) x where (x->>'pc_id')::uuid = pc.id;
  return query select '3 reminder'::text, 'sent this month: not listed again'::text, '0'::text, n::text, __verdict(n = 0);

  -- ============ 4. the switch ============
  delete from pc_report_reminders where pc_id = pc.id;
  perform __as(pc.id);
  begin perform set_pc_reminders(false); txt := 'changed';
  exception when others then txt := 'refused'; end;
  return query select '4 switch'::text, 'a PC cannot turn it off'::text, 'refused'::text, txt, __verdict(txt = 'refused');
  perform __as(ad_id);
  perform set_pc_reminders(false);
  j := pc_reminder_status();
  perform __as(null, 'postgres');
  select count(*) into n from jsonb_array_elements(pc_reminders_due()) x where (x->>'pc_id')::uuid = pc.id;
  return query select '4 switch'::text, 'off: nobody is listed; the admin reads it'::text, '0, off'::text,
    n || ', ' || (case when (j->>'enabled')::boolean then 'on' else 'off' end),
    __verdict(n = 0 and not (j->>'enabled')::boolean);
  perform __as(null, 'postgres');
  update pc_reminder_policy set enabled = true;

  -- ============ 5. grants ============
  for txt in select unnest(array['pc_reminders_due()', 'pc_reminder_mark(uuid,integer,text)', 'queue_pc_reminders()']) loop
    return query select '5 grants'::text, txt || ' — nobody'::text, 'nobody'::text,
      (case when has_function_privilege('authenticated', 'public.' || txt, 'execute') then 'authenticated' else 'nobody' end),
      __verdict(not has_function_privilege('authenticated', 'public.' || txt, 'execute'));
  end loop;
  return query select '5 grants'::text, 'student_set_name — signed out too'::text, 'anon'::text,
    (case when has_function_privilege('anon', 'public.student_set_name(text,text)', 'execute') then 'anon' else 'nobody' end),
    __verdict(has_function_privilege('anon', 'public.student_set_name(text,text)', 'execute'));

  -- Cleanup.
  delete from pc_report_reminders where pc_id in (pc.id, pc2.id);
  delete from parent_report_emails where student_id = done_s.id;
  delete from sessions where teacher_id = t_id;
  delete from student_login_keys where student_id in (done_s.id, idle_s.id, other_s.id);
  delete from profiles where id in (done_s.id, idle_s.id, other_s.id, t_id, ad_id, pc.id, pc2.id);
  delete from auth.users where id in (t_id, ad_id);
end $fn$;

select * from public.__name_check();

drop function public.__name_check();
drop function public.__verdict(boolean);
drop function public.__as(uuid, text);
