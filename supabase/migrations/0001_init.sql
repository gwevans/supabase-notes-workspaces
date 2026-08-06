create table notes (
  id uuid primary key default gen_random_uuid(),
  org_id uuid not null,
  author_id uuid not null,
  body text not null,
  created_at timestamptz not null default now()
);

create table memberships (
  user_id uuid not null,
  org_id uuid not null,
  primary key (user_id, org_id)
);

grant select, insert, update, delete on notes to authenticated;
grant select on memberships to authenticated;

alter table notes enable row level security;

create policy "members can read notes"
on notes
for select
to authenticated
using (
  exists (
    select 1
    from memberships m
    where m.user_id = auth.uid()
  )
);

create policy "members can insert notes"
on notes
for insert
to authenticated
with check (
  author_id = auth.uid()
  and exists (
    select 1
    from memberships m
    where m.user_id = auth.uid()
      and m.org_id = notes.org_id
  )
);

create policy "authors can update notes"
on notes
for update
to authenticated
using (author_id = auth.uid())
with check (
  author_id = auth.uid()
  and exists (
    select 1
    from memberships m
    where m.user_id = auth.uid()
      and m.org_id = notes.org_id
  )
);

create policy "authors can delete notes"
on notes
for delete
to authenticated
using (author_id = auth.uid());
