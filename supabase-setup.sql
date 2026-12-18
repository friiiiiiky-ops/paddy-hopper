create table if not exists public.scores (
  player_id text primary key check (char_length(player_id) between 3 and 80),
  name text not null check (char_length(name) between 2 and 14),
  score integer not null check (score between 1 and 1000000),
  updated_at timestamptz not null default now()
);

alter table public.scores enable row level security;

drop policy if exists "Anyone can read scores" on public.scores;
create policy "Anyone can read scores"
  on public.scores for select to anon, authenticated using (true);

drop policy if exists "Anyone can submit scores" on public.scores;
drop policy if exists "Players can update scores" on public.scores;
drop policy if exists "Players can update their own scores" on public.scores;
drop policy if exists "Authenticated players can submit scores" on public.scores;
create policy "Authenticated players can submit scores"
  on public.scores for insert to authenticated
  with check (player_id = 'u:' || auth.uid()::text);

create policy "Players can update their own scores"
  on public.scores for update to authenticated
  using (player_id = 'u:' || auth.uid()::text)
  with check (player_id = 'u:' || auth.uid()::text);

grant select on public.scores to anon, authenticated;
revoke insert, update on public.scores from anon;
grant insert, update on public.scores to authenticated;

create or replace function public.keep_high_score()
returns trigger
language plpgsql
as $$
begin
  if new.score < old.score then
    new.score := old.score;
  end if;
  new.updated_at := now();
  return new;
end;
$$;

drop trigger if exists keep_high_score on public.scores;
create trigger keep_high_score
  before update on public.scores
  for each row execute function public.keep_high_score();
