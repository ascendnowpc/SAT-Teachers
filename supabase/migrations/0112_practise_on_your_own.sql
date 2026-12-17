-- ============================================================================
--  0112 — practise on your own
--
--  On My tests the student sees the target tests their teacher booked, and
--  when nothing is booked, "All good, no test assigned" and a way to practise
--  on their own: a topic and a level, ten questions.
--
--    a practice set  up to 10 questions of one domain, or one skill of it, at
--                    one level. From the practice pool (0060) only: never a
--                    question of the three level tests, of a fixed set (0109)
--                    or of a target test booked for this student. Questions
--                    the student has not met come first.
--    an answer       marked at once, and the right answer and its explanation
--                    come back with it: practice is not a test. Nothing here
--                    counts toward progress, the reports or the domain lines.
--    seen            a practised question counts as seen (student_has_seen),
--                    so the teacher's next target test draws on fresh ones.
--
--  The student has no Supabase account (0067): every call takes their key.
-- ============================================================================

create table if not exists practice_sets (
  id          uuid primary key default gen_random_uuid(),
  student_id  uuid not null references profiles(id) on delete cascade,
  subject     text not null check (subject in ('english', 'mathematics')),
  section     text not null,
  skill       text,
  level       difficulty_level not null,
  created_at  timestamptz not null default now(),
  finished_at timestamptz
);

create table if not exists practice_items (
  set_id      uuid not null references practice_sets(id) on delete cascade,
  position    int not null check (position between 1 and 10),
  question_id uuid not null references questions(id) on delete cascade,
  chosen      answer_option,
  entered     text check (entered is null or length(entered) <= 40),
  is_correct  boolean,
  answered_at timestamptz,
  primary key (set_id, position),
  unique (set_id, question_id)
);

create index if not exists practice_sets_student_idx on practice_sets (student_id, created_at desc);
create index if not exists practice_items_question_idx on practice_items (question_id);

comment on table practice_sets is 'A student''s own practice: one topic, one level, up to 10 questions (0112).';
comment on table practice_items is 'The questions of a practice set and the student''s answers (0112).';

-- Read and written through the functions below only.
alter table practice_sets enable row level security;
alter table practice_items enable row level security;
revoke all on practice_sets, practice_items from anon, authenticated;

-- ------------------------------------------------------------------ pool ---
-- Internal. What a student may practise in a subject: published questions of
-- the active practice pool, with a skill, in none of the three level tests and
-- in no fixed set.
create or replace function public.practice_pool(p_subject text)
returns table (question_id uuid, section text, skill text, difficulty difficulty_level)
language sql stable security definer set search_path = public as $$
  select distinct q.id, q.section, q.skill, q.difficulty
    from questions q
    join question_set_items qi on qi.question_id = q.id
    join question_sets qs      on qs.id = qi.set_id
   where q.status = 'published'
     and q.skill is not null
     and qs.subject = p_subject
     and qs.is_active
     and qs.kind = 'practice'
     and not exists (select 1 from question_set_items qi2
                       join question_sets qs2 on qs2.id = qi2.set_id
                      where qi2.question_id = q.id and qs2.level is not null)
     and not exists (select 1 from fixed_set_items f where f.question_id = q.id)
$$;

revoke execute on function public.practice_pool(text) from public, anon, authenticated;

-- ------------------------------------------------------------------ seen ---
-- 0061's rule, and now a question the student was given to practise too.
create or replace function public.student_has_seen(p_student uuid, p_question uuid)
returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from session_items
                  where student_id = p_student and question_id = p_question and status <> 'staged')
      or exists (select 1 from practice_items i
                   join practice_sets s on s.id = i.set_id
                  where s.student_id = p_student and i.question_id = p_question);
$$;

revoke execute on function public.student_has_seen(uuid, uuid) from public, anon, authenticated;

-- ------------------------------------------------------------------ item ---
-- Internal. One question of a set as the student sees it: the answer and the
-- explanation only once they have answered.
create or replace function public.practice_item_json(p_set uuid, p_position int)
returns jsonb
language sql stable security definer set search_path = public as $$
  select jsonb_build_object(
    'position',    i.position,
    'answered',    i.answered_at is not null,
    'chosen',      i.chosen,
    'entered',     i.entered,
    'is_correct',  i.is_correct,
    'correct_option', case when i.answered_at is not null then k.correct_option end,
    'accepted',    case when i.answered_at is not null then array_to_string(k.accepted, ', ') end,
    'explanation', case when i.answered_at is not null then k.explanation end,
    'question', jsonb_build_object(
      'id',                q.id,
      'answer_kind',       q.answer_kind,
      'passage',           q.passage,
      'passage_underline', q.passage_underline,
      'stem',              q.stem,
      'image_url',         q.image_url,
      'options', coalesce((select jsonb_agg(jsonb_build_object('label', o.label, 'body', o.body,
                                                              'image_url', o.image_url)
                                            order by o.label)
                             from question_options o where o.question_id = q.id), '[]'::jsonb)))
    from practice_items i
    join questions q on q.id = i.question_id
    left join question_keys k on k.question_id = i.question_id
   where i.set_id = p_set and i.position = p_position;
$$;

revoke execute on function public.practice_item_json(uuid, int) from public, anon, authenticated;

-- ------------------------------------------------------------------ menu ---
-- What there is to practise, per skill and level, and the set they left
-- half done, to carry on with.
create or replace function public.student_practice_menu(p_key text)
returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare
  v_student uuid := student_for_key(p_key);
begin
  return jsonb_build_object(
    'topics', coalesce((
      select jsonb_agg(jsonb_build_object('subject', x.subject, 'section', x.section, 'skill', x.skill,
                                          'easy', x.easy, 'medium', x.medium, 'hard', x.hard)
                       order by x.subject, x.section, x.skill)
        from (select p.subject, p.section, p.skill,
                     count(*) filter (where p.difficulty = 'easy')   as easy,
                     count(*) filter (where p.difficulty = 'medium') as medium,
                     count(*) filter (where p.difficulty = 'hard')   as hard
                from (select 'english' as subject, * from practice_pool('english')
                      union all
                      select 'mathematics', * from practice_pool('mathematics')) p
               group by 1, 2, 3) x), '[]'::jsonb),
    'open', (
      select jsonb_build_object('id', s.id, 'subject', s.subject, 'section', s.section, 'skill', s.skill,
                                'level', s.level,
                                'answered', (select count(*) from practice_items i
                                              where i.set_id = s.id and i.answered_at is not null),
                                'total', (select count(*) from practice_items i where i.set_id = s.id))
        from practice_sets s
       where s.student_id = v_student
         and s.finished_at is null
         and exists (select 1 from practice_items i where i.set_id = s.id and i.answered_at is not null)
       order by s.created_at desc
       limit 1));
end $$;

-- ----------------------------------------------------------------- start ---
-- A new set: up to 10 questions, the ones they have not met first. A set they
-- left without answering anything is cleared away. Returns the set's id.
create or replace function public.student_practice_start(
  p_key     text,
  p_subject text,
  p_section text,
  p_skill   text,
  p_level   difficulty_level
) returns uuid
language plpgsql security definer set search_path = public as $$
declare
  v_student uuid := student_for_key(p_key);
  v_set     uuid;
  v_n       int;
begin
  if p_subject is null or p_subject not in ('english', 'mathematics') then
    raise exception 'pick English or Math';
  end if;
  if nullif(btrim(p_section), '') is null then raise exception 'pick a topic'; end if;
  if p_level is null then raise exception 'pick a level'; end if;

  delete from practice_sets s
   where s.student_id = v_student
     and s.finished_at is null
     and not exists (select 1 from practice_items i where i.set_id = s.id and i.answered_at is not null);

  insert into practice_sets (student_id, subject, section, skill, level)
  values (v_student, p_subject, p_section, nullif(btrim(p_skill), ''), p_level)
  returning id into v_set;

  insert into practice_items (set_id, position, question_id)
  select v_set, row_number() over (order by x.seen, x.r), x.question_id
    from (select p.question_id,
                 student_has_seen(v_student, p.question_id) as seen,
                 random() as r
            from practice_pool(p_subject) p
           where p.section = p_section
             and (nullif(btrim(p_skill), '') is null or p.skill = btrim(p_skill))
             and p.difficulty = p_level
             and not exists (select 1 from targeted_set_items t
                               join sessions s on s.id = t.session_id
                              where s.student_id = v_student and t.question_id = p.question_id)
           order by 2, 3
           limit 10) x;
  get diagnostics v_n = row_count;

  if v_n = 0 then
    delete from practice_sets where id = v_set;
    raise exception 'nothing to practise on this yet — try another level';
  end if;
  return v_set;
end $$;

-- ------------------------------------------------------------------- set ---
create or replace function public.student_practice_set(p_key text, p_set uuid)
returns jsonb
language plpgsql stable security definer set search_path = public as $$
declare
  v_student uuid := student_for_key(p_key);
  s practice_sets;
begin
  select * into s from practice_sets where id = p_set and student_id = v_student;
  if not found then raise exception 'no such practice set'; end if;
  return jsonb_build_object(
    'id', s.id, 'subject', s.subject, 'section', s.section, 'skill', s.skill, 'level', s.level,
    'finished_at', s.finished_at,
    'items', coalesce((select jsonb_agg(practice_item_json(s.id, i.position) order by i.position)
                         from practice_items i where i.set_id = s.id), '[]'::jsonb));
end $$;

-- ---------------------------------------------------------------- answer ---
-- Marks one answer, once; answering again changes nothing. Returns the item
-- with its answer and explanation.
create or replace function public.student_practice_answer(
  p_key      text,
  p_set      uuid,
  p_position int,
  p_option   answer_option default null,
  p_entered  text default null
) returns jsonb
language plpgsql security definer set search_path = public as $$
declare
  v_student uuid := student_for_key(p_key);
  v_item    practice_items;
  v_kind    text;
  v_key     question_keys;
  v_right   boolean;
  v_entered text := nullif(btrim(coalesce(p_entered, '')), '');
begin
  perform 1 from practice_sets where id = p_set and student_id = v_student for update;
  if not found then raise exception 'no such practice set'; end if;

  select * into v_item from practice_items where set_id = p_set and position = p_position;
  if not found then raise exception 'no such question in this set'; end if;
  if v_item.answered_at is not null then return practice_item_json(p_set, p_position); end if;

  select answer_kind into v_kind from questions where id = v_item.question_id;
  select * into v_key from question_keys where question_id = v_item.question_id;

  if v_kind = 'entry' then
    if v_entered is null then raise exception 'type an answer'; end if;
    if length(v_entered) > 40 then raise exception 'that answer is too long'; end if;
    v_right := coalesce(entry_is_right(v_entered, v_key.accepted), false);
    update practice_items set entered = v_entered, is_correct = v_right, answered_at = now()
     where set_id = p_set and position = p_position;
  else
    if p_option is null then raise exception 'pick an answer'; end if;
    if not exists (select 1 from question_options where question_id = v_item.question_id and label = p_option) then
      raise exception 'that is not one of the options';
    end if;
    v_right := coalesce(p_option = v_key.correct_option, false);
    update practice_items set chosen = p_option, is_correct = v_right, answered_at = now()
     where set_id = p_set and position = p_position;
  end if;

  update practice_sets s set finished_at = now()
   where s.id = p_set
     and not exists (select 1 from practice_items i where i.set_id = s.id and i.answered_at is null);

  return practice_item_json(p_set, p_position);
end $$;

-- ---------------------------------------------------------------- grants ---
revoke execute on function public.student_practice_menu(text) from public, anon, authenticated;
revoke execute on function public.student_practice_start(text, text, text, text, difficulty_level) from public, anon, authenticated;
revoke execute on function public.student_practice_set(text, uuid) from public, anon, authenticated;
revoke execute on function public.student_practice_answer(text, uuid, int, answer_option, text) from public, anon, authenticated;
grant  execute on function public.student_practice_menu(text) to anon, authenticated;
grant  execute on function public.student_practice_start(text, text, text, text, difficulty_level) to anon, authenticated;
grant  execute on function public.student_practice_set(text, uuid) to anon, authenticated;
grant  execute on function public.student_practice_answer(text, uuid, int, answer_option, text) to anon, authenticated;

comment on function public.student_practice_menu(text) is
  'The student''s practice topics with counts per level, and the set they left half done (0112).';
comment on function public.student_practice_start(text, text, text, text, difficulty_level) is
  'Starts a practice set of up to 10 questions on a domain or skill at one level (0112).';
comment on function public.student_practice_set(text, uuid) is
  'A practice set and its questions; answers and explanations once answered (0112).';
comment on function public.student_practice_answer(text, uuid, int, answer_option, text) is
  'Marks one practice answer, once, and returns it with the right answer and explanation (0112).';
