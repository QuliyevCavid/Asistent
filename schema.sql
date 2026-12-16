create table public.tasks (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title text not null check (char_length(title) between 1 and 200),
  due timestamp without time zone not null,
  done boolean not null default false,
  note text,
  missed integer not null default 0
);
alter table public.tasks enable row level security;
create policy "own tasks" on public.tasks for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.tasks from anon;
grant select, insert, update, delete on public.tasks to authenticated;
