-- Request Stop · database setup
-- Paste this whole file into Supabase → SQL Editor → New query, then click Run.
-- Before running, replace OWNER_EMAIL (two places below) with the email you log in with.

-- 1. One row per test session -------------------------------------------------
create table if not exists public.sessions (
  id                  uuid primary key default gen_random_uuid(),
  created_at          timestamptz not null default now(),
  tester_no           int  not null,
  tester              text generated always as ('P' || lpad(tester_no::text, 2, '0')) stored,
  version             text not null,            -- simulation version, e.g. 'A'
  sim_version         int  not null,            -- build number of the game
  source              text not null check (source in ('remote', 'in-person')),
  bus_familiarity     text,                     -- 'Never' / 'A few times' / 'Regularly'
  result              text not null,
  success             boolean not null,
  total_time_s        numeric,
  buses_passed        int,
  hand_raises         int,
  hand_raises_away    int,
  first_hand_raise_s  numeric,
  sign_opens          int,
  sign_time_s         numeric,
  door                text,
  bumps               int,
  bystanders          int,
  answer_hand         text,                     -- "What made you raise your hand, or not?"
  answer_sign         text,                     -- "Did you read the sign? Why or why not?"
  user_agent          text,
  log                 jsonb not null default '[]'::jsonb
);

-- 2. Lock the table down -------------------------------------------------------
-- Row level security is on and visitors get no direct access at all.
-- They can only add data through the two functions below.
alter table public.sessions enable row level security;
revoke all on public.sessions from anon, authenticated;
grant select, delete on public.sessions to authenticated;

drop policy if exists "owner can read" on public.sessions;
create policy "owner can read" on public.sessions
  for select to authenticated
  using ((auth.jwt() ->> 'email') = 'OWNER_EMAIL');

drop policy if exists "owner can delete" on public.sessions;
create policy "owner can delete" on public.sessions
  for delete to authenticated
  using ((auth.jwt() ->> 'email') = 'OWNER_EMAIL');

-- 3. Save a finished session and hand out the tester number ---------------------
-- Tester number = highest number still in the table + 1, so deleting the latest
-- session frees its number. The lock stops two testers getting the same number.
create or replace function public.submit_session(s jsonb)
returns jsonb
language plpgsql
security definer
set search_path = public
as $$
declare
  n   int;
  new_id uuid;
begin
  if jsonb_typeof(s) <> 'object' or length(s::text) > 200000 then
    raise exception 'invalid session';
  end if;
  perform pg_advisory_xact_lock(424242);
  select coalesce(max(tester_no), 0) + 1 into n from sessions;
  insert into sessions (
    tester_no, version, sim_version, source, bus_familiarity, result, success,
    total_time_s, buses_passed, hand_raises, hand_raises_away, first_hand_raise_s,
    sign_opens, sign_time_s, door, bumps, bystanders, user_agent, log)
  values (
    n,
    left(coalesce(s->>'version', '?'), 10),
    coalesce((s->>'sim_version')::int, 0),
    case when s->>'source' = 'in-person' then 'in-person' else 'remote' end,
    left(s->>'bus_familiarity', 40),
    left(coalesce(s->>'result', 'Unknown'), 60),
    coalesce((s->>'success')::boolean, false),
    (s->>'total_time_s')::numeric,
    (s->>'buses_passed')::int,
    (s->>'hand_raises')::int,
    (s->>'hand_raises_away')::int,
    (s->>'first_hand_raise_s')::numeric,
    (s->>'sign_opens')::int,
    (s->>'sign_time_s')::numeric,
    left(s->>'door', 20),
    (s->>'bumps')::int,
    (s->>'bystanders')::int,
    left(s->>'user_agent', 200),
    case when jsonb_typeof(s->'log') = 'array' then s->'log' else '[]'::jsonb end)
  returning id into new_id;
  return jsonb_build_object('id', new_id, 'tester', 'P' || lpad(n::text, 2, '0'));
end;
$$;

-- 4. Add the two end-of-session answers (only to a session saved in the last hour)
create or replace function public.add_answers(session_id uuid, answer_hand text, answer_sign text)
returns void
language plpgsql
security definer
set search_path = public
as $$
begin
  update sessions
     set answer_hand = nullif(left(add_answers.answer_hand, 1000), ''),
         answer_sign = nullif(left(add_answers.answer_sign, 1000), '')
   where id = session_id
     and created_at > now() - interval '1 hour'
     and sessions.answer_hand is null
     and sessions.answer_sign is null;
end;
$$;

revoke all on function public.submit_session(jsonb) from public;
revoke all on function public.add_answers(uuid, text, text) from public;
grant execute on function public.submit_session(jsonb) to anon, authenticated;
grant execute on function public.add_answers(uuid, text, text) to anon, authenticated;
