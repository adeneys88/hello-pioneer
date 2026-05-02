alter table notes
  add column user_id uuid not null references auth.users(id) on delete cascade;

alter table notes enable row level security;

create policy "users can view their own notes"
  on notes for select
  using (auth.uid() = user_id);

create policy "users can create their own notes"
  on notes for insert
  with check (auth.uid() = user_id);

create policy "users can update their own notes"
  on notes for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

create policy "users can delete their own notes"
  on notes for delete
  using (auth.uid() = user_id);
