-- ============================================================================
--  0110 — the student's own name, and a monthly nudge to the PC
--
--  Two answers from Ascend Now (7 Dec):
--
--    "The students should be able to add their own name" — kept simple until
--    the CRM: the student sets the name on their account, by their key, at the
--    first login or in Settings. The Student ID they sign in with is issued
--    and never follows the name (0044 guards it).
--
--    The scope's optional monthly reminder, "yes": on the 1st of each month
--    every active PC with students who have done a check-in is emailed the
--    list — each student, and when their Section Progress Report was last
--    emailed to the parent (0103) — so the report goes out. Once a month per
--    PC, however often it is triggered; on until an admin turns it off.
--
--    student_set_name(key, name)     the student's own name
--    pc_reminders_due()              internal: whom to remind, with what
--    pc_reminder_mark(pc, n, error)  internal: reminded this month
--    queue_pc_reminders()            the monthly schedule's call
--    set_pc_reminders(on)            the admin's switch
--    pc_reminder_status()            the admin's view
-- ============================================================================

-- ---------------------------------------------------------------- a name ---
create or replace function public.student_set_name(p_key text, p_name text)
returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  v_student uuid := student_for_key(p_key);
  v_name    text := regexp_replace(btrim(coalesce(p_name, '')), '\s+', ' ', 'g');
begin
  if length(v_name) < 2 or length(v_name) > 80 then
    raise exception 'a name is 2 to 80 characters';
  end if;
  if v_name !~ '[[:alpha:]]' then
    raise exception 'a name has letters in it';
  end if;
  update profiles set full_name = v_name where id = v_student and role = 'student';
  return jsonb_build_object('full_name', v_name);
end $$;

revoke execute on function public.student_set_name(text, text) from public, anon, authenticated;
grant  execute on function public.student_set_name(text, text) to anon, authenticated;

comment on function public.student_set_name(text, text) is
  'The signed-in student sets their own name, 2 to 80 characters; their Student ID does not change (0110).';

-- ------------------------------------------------------- the monthly nudge ---
create table if not exists pc_reminder_policy (
  id          boolean primary key default true check (id),
  enabled     boolean not null default true,
  updated_at  timestamptz not null default now(),
  updated_by  uuid references profiles(id) on delete set null,
  last_run_at timestamptz,
  last_run    jsonb
);

insert into pc_reminder_policy (id) values (true) on conflict (id) do nothing;

create table if not exists pc_report_reminders (
  pc_id    uuid not null references profiles(id) on delete cascade,
  month    date not null,
  sent_at  timestamptz,
  error    text,
  students int not null default 0,
  primary key (pc_id, month)
);

comment on table pc_reminder_policy is 'Whether PCs are reminded monthly to send the parent report (0110). One row; on by default.';
comment on table pc_report_reminders is 'Each PC''s monthly reminder: sent once a month (0110).';

alter table pc_reminder_policy enable row level security;
alter table pc_report_reminders enable row level security;
drop policy if exists pc_reminder_policy_admin_read on pc_reminder_policy;
create policy pc_reminder_policy_admin_read on pc_reminder_policy for select using ((select is_admin()));
drop policy if exists pc_report_reminders_admin_read on pc_report_reminders;
create policy pc_report_reminders_admin_read on pc_report_reminders for select using ((select is_admin()));
revoke insert, update, delete, truncate on pc_reminder_policy, pc_report_reminders from anon, authenticated;

-- Internal: every active PC not yet reminded this month, with their students
-- who have done a check-in and when each one's report last went to a parent.
create or replace function public.pc_reminders_due()
returns jsonb
language sql stable security definer set search_path = public as $$
  select coalesce(jsonb_agg(x.pc order by x.pc->>'name'), '[]'::jsonb) from (
    select jsonb_build_object(
             'pc_id', pc.id, 'name', pc.full_name, 'email', pc.email,
             'students', (select jsonb_agg(jsonb_build_object(
                                   'id', s.id, 'full_name', s.full_name, 'display_id', s.display_id,
                                   'last_sent', (select max(e.created_at) from parent_report_emails e
                                                  where e.student_id = s.id and e.status = 'sent'))
                                   order by s.full_name)
                            from profiles s
                           where s.role = 'student' and s.pc_id = pc.id
                             and exists (select 1 from sessions x where x.student_id = s.id and x.status = 'completed'))) as pc
      from profiles pc
     where pc.role = 'pc' and pc.is_active and pc.email is not null
       and (select enabled from pc_reminder_policy)
       and exists (select 1 from profiles s
                    where s.role = 'student' and s.pc_id = pc.id
                      and exists (select 1 from sessions x where x.student_id = s.id and x.status = 'completed'))
       and not exists (select 1 from pc_report_reminders r
                        where r.pc_id = pc.id and r.month = date_trunc('month', now())::date and r.sent_at is not null)
  ) x
$$;

create or replace function public.pc_reminder_mark(p_pc uuid, p_students int, p_error text default null)
returns void
language sql security definer set search_path = public as $$
  insert into pc_report_reminders (pc_id, month, sent_at, error, students)
  values (p_pc, date_trunc('month', now())::date, case when p_error is null then now() end, p_error, coalesce(p_students, 0))
  on conflict (pc_id, month) do update
     set sent_at = coalesce(pc_report_reminders.sent_at, excluded.sent_at),
         error = excluded.error, students = excluded.students
$$;

revoke execute on function public.pc_reminders_due() from public, anon, authenticated;
revoke execute on function public.pc_reminder_mark(uuid, int, text) from public, anon, authenticated;
grant  execute on function public.pc_reminders_due() to service_role;
grant  execute on function public.pc_reminder_mark(uuid, int, text) to service_role;

-- The schedule's call: asks pc_report_reminder to send, as 0107 asks
-- retention_notice. Best effort; nothing is lost by a missed month's call
-- but the month's reminder.
create or replace function public.queue_pc_reminders()
returns boolean
language plpgsql security definer set search_path = public as $$
declare v_url text;
begin
  if not (select enabled from pc_reminder_policy) then
    update pc_reminder_policy set last_run_at = now(), last_run = jsonb_build_object('ran', false, 'reason', 'off');
    return false;
  end if;
  select value into v_url from app_config where key = 'functions_url';
  if v_url is null then return false; end if;
  begin
    perform net.http_post(
      url     := rtrim(v_url, '/') || '/pc_report_reminder',
      body    := '{}'::jsonb,
      headers := '{"Content-Type": "application/json"}'::jsonb,
      timeout_milliseconds := 120000
    );
    update pc_reminder_policy set last_run_at = now(), last_run = jsonb_build_object('ran', true);
    return true;
  exception when others then
    raise warning 'could not queue the PC reminders: %', sqlerrm;
    return false;
  end;
end $$;

revoke execute on function public.queue_pc_reminders() from public, anon, authenticated;

create or replace function public.set_pc_reminders(p_enabled boolean)
returns void
language plpgsql security definer set search_path = public as $$
begin
  if not is_admin() then raise exception 'only an admin can change this'; end if;
  update pc_reminder_policy set enabled = coalesce(p_enabled, false), updated_at = now(), updated_by = auth.uid();
end $$;

revoke execute on function public.set_pc_reminders(boolean) from public, anon, authenticated;
grant  execute on function public.set_pc_reminders(boolean) to authenticated;

create or replace function public.pc_reminder_status()
returns jsonb
language plpgsql stable security definer set search_path = public as $$
begin
  if not is_admin() then raise exception 'only an admin can see this'; end if;
  return jsonb_build_object(
    'enabled', (select enabled from pc_reminder_policy),
    'this_month', date_trunc('month', now())::date,
    'sent', (select count(*) from pc_report_reminders where month = date_trunc('month', now())::date and sent_at is not null),
    'failed', coalesce((select jsonb_agg(jsonb_build_object('pc', p.full_name, 'error', r.error))
                          from pc_report_reminders r join profiles p on p.id = r.pc_id
                         where r.month = date_trunc('month', now())::date and r.sent_at is null and r.error is not null), '[]'::jsonb),
    'next_on', (date_trunc('month', now()) + interval '1 month')::date);
end $$;

revoke execute on function public.pc_reminder_status() from public, anon, authenticated;
grant  execute on function public.pc_reminder_status() to authenticated;

-- The 1st of every month at 08:13 UTC, where the project has pg_cron.
do $$
begin
  if exists (select 1 from pg_available_extensions where name = 'pg_cron') then
    create extension if not exists pg_cron;
    perform cron.schedule('sat-pc-reminder', '13 8 1 * *', 'select public.queue_pc_reminders()');
  end if;
exception when others then
  raise warning 'pg_cron not scheduled (%): the monthly PC reminder will not run on its own', sqlerrm;
end $$;
