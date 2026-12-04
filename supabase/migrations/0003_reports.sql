-- Reporting messages. Any Google-signed-in player can report a message they can see, once.
-- A message reported by three different players is hidden from everyone except its author.
-- Reports can't be read through the API; the project owner reviews them in the Supabase dashboard
-- (Table Editor → message_reports).

alter table public.messages add column if not exists hidden boolean not null default false;

create table if not exists public.message_reports (
  message_id bigint not null references public.messages(id) on delete cascade,
  reporter   uuid   not null default auth.uid() references auth.users(id) on delete cascade,
  reason     text   check (reason is null or char_length(reason) <= 200),
  created_at timestamptz not null default now(),
  primary key (message_id, reporter)
);
alter table public.message_reports enable row level security;

create policy "google accounts only" on public.message_reports as restrictive
  for all to authenticated using (private.is_full_account()) with check (private.is_full_account());
create policy "report messages you can see" on public.message_reports
  for insert to authenticated
  with check (reporter = (select auth.uid())
              and exists (select 1 from public.messages m where m.id = message_id and m.user_id <> (select auth.uid())));

create or replace function private.hide_reported() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  if (select count(*) from public.message_reports r where r.message_id = new.message_id) >= 3 then
    update public.messages set hidden = true where id = new.message_id;
  end if;
  return null;
end $$;
revoke all on function private.hide_reported() from public, anon, authenticated;
drop trigger if exists hide_reported on public.message_reports;
create trigger hide_reported after insert on public.message_reports
  for each row execute function private.hide_reported();

-- hidden messages stay readable by their author only
drop policy if exists "read messages in rooms you can access" on public.messages;
create policy "read messages in rooms you can access" on public.messages
  for select to authenticated
  using (private.can_access_room(room_id) and (not hidden or user_id = (select auth.uid())));

grant insert on public.message_reports to authenticated;
