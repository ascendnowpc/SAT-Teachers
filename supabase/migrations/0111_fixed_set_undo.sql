-- ============================================================================
--  0111 — undo and redo a swap on a fixed set
--
--  A swap (0109) draws another question of the same difficulty at random, so
--  a tutor who swaps one away and then wants it back had no way to ask for it.
--  The page keeps the swaps made on it, and Undo and Redo put a named question
--  back in its place:
--
--    put_fixed_set_question(set, position, question)
--
--  The same rules as a swap: the set is a draft, the question is on the
--  set's domain at the difficulty of the one it replaces, and no set of the
--  domain already holds it. Putting back the question already there is a
--  no-op. Safe at any time: one new function.
-- ============================================================================

create or replace function public.put_fixed_set_question(p_set uuid, p_position int, p_question uuid)
returns uuid
language plpgsql security definer set search_path = public as $$
declare
  s     fixed_sets;
  v_old uuid;
  v_lvl difficulty_level;
begin
  perform fixed_sets_guard();
  select * into s from fixed_sets where id = p_set;
  if s.id is null then raise exception 'no such set'; end if;
  if s.status <> 'draft' then raise exception 'an approved set is locked: put it back to draft first'; end if;
  select i.question_id, q.difficulty into v_old, v_lvl
    from fixed_set_items i join questions q on q.id = i.question_id
   where i.set_id = p_set and i.position = p_position;
  if v_old is null then raise exception 'no question there'; end if;
  if v_old = p_question then return p_question; end if;

  if not exists (select 1 from fixed_set_pool(s.subject, s.section) fp
                  where fp.question_id = p_question and fp.difficulty = v_lvl) then
    raise exception 'that question is not a % question on this domain', v_lvl;
  end if;
  if exists (select 1 from fixed_set_items i join fixed_sets o on o.id = i.set_id
              where o.section = s.section and i.question_id = p_question) then
    raise exception 'that question is already in a set of this domain';
  end if;

  update fixed_set_items set question_id = p_question where set_id = p_set and position = p_position;
  return p_question;
end $$;

revoke execute on function public.put_fixed_set_question(uuid, int, uuid) from public, anon, authenticated;
grant  execute on function public.put_fixed_set_question(uuid, int, uuid) to authenticated;
