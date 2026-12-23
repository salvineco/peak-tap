-- Peak Tap leaderboard. Run once in the Supabase SQL editor.
-- One row per device per daily game. Players can read the board and add their own score,
-- but nobody can edit or delete scores through the public key.

create table if not exists public.scores (
  player uuid not null,                -- random id kept on the player's device
  day date not null,                   -- which daily game
  name text not null check (char_length(btrim(name)) between 1 and 20),
  score int not null check (score between 0 and 1000),
  miles numeric(6,1) not null check (miles >= 0),
  created_at timestamptz not null default now(),
  primary key (player, day)
);

alter table public.scores enable row level security;

drop policy if exists "anyone can read scores" on public.scores;
create policy "anyone can read scores" on public.scores for select to anon, authenticated using (true);

drop policy if exists "post today's score" on public.scores;
create policy "post today's score" on public.scores for insert to anon, authenticated
  with check (day between current_date - 2 and current_date + 1);

-- The device id stays private: the public key can read every column except player.
revoke all on public.scores from anon, authenticated;
grant select (day, name, score, miles, created_at) on public.scores to anon, authenticated;
grant insert (player, day, name, score, miles) on public.scores to anon, authenticated;

-- All-time board: latest name, best daily score, games played and longest streak per player.
create or replace view public.all_time as
with runs as (
  select player, count(*) as len
  from (select player, day - (row_number() over (partition by player order by day))::int as grp from public.scores) d
  group by player, grp
),
latest as (
  select distinct on (player) player, name from public.scores order by player, created_at desc
)
select l.name, max(s.score) as best, count(*) as played, (select max(len) from runs r where r.player = l.player) as streak
from public.scores s join latest l using (player)
group by l.player, l.name;

revoke all on public.all_time from anon, authenticated;
grant select on public.all_time to anon, authenticated;
